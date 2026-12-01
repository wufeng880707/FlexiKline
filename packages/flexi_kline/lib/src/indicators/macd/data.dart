// Copyright 2024 Andy.Zhao
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

part of 'macd.dart';

@visibleForTesting
extension CandleMacdExt on FlexiCandleModel {
  List<double?>? macdList(int dataIndex) => getTypedSlotList<double>(dataIndex);

  double? macdDif(int dataIndex) {
    final list = macdList(dataIndex);
    return (list != null && list.isNotEmpty) ? list[0] : null;
  }

  double? macdDea(int dataIndex) {
    final list = macdList(dataIndex);
    return (list != null && list.length > 1) ? list[1] : null;
  }

  double? macdVal(int dataIndex) {
    final list = macdList(dataIndex);
    return (list != null && list.length > 2) ? list[2] : null;
  }

  bool isValidMacdData(int dataIndex) {
    final list = macdList(dataIndex);
    return list != null && list.length >= 3 && list[0] != null && list[1] != null && list[2] != null;
  }

  void cleanMacd(int dataIndex) => cleanTypedSlot(dataIndex);
}

mixin MacdDataMixin<T extends MACDIndicator> on IndicatorCalculationScope<T> {
  MACDParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheMacd(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  void calcuAndCacheMacd(
    MACDParam param, {
    required int start,
    required int end,
    bool reset = false,
  }) {
    final list = klineData.list;
    final len = list.length;
    if (reset) {
      for (final m in list) {
        m.cleanMacd(dataIndex);
      }
    }

    // 📊 从配置中获取计算参数
    final s = param.s; // 短周期 EMA (如: 12)
    final l = param.l; // 长周期 EMA (如: 26)
    final m = param.m; // 信号周期 EMA (如: 9)

    // 📋 验证配置参数的有效性
    if (!param.isValid(len)) {
      // 参数无效时直接返回，避免无效计算
      return;
    }

    // updateLatest 仅改写尾段，以 start - 1 的内部值递推。
    if (!reset && start > 0 && _tryIncrementalMacd(param, start: start, end: end)) {
      return;
    }

    // 蜡烛按时间升序排列。
    final closeValues = list.map((c) => c.close).toList();

    // 1. 计算短期和长期EMA
    final emaS = calculateEmaSeries(closeValues, s);
    final emaL = calculateEmaSeries(closeValues, l);

    // 2. 计算DIF
    final difList = List<double?>.filled(len, null);
    for (int i = 0; i < len; i++) {
      if (emaS[i] != null && emaL[i] != null) {
        difList[i] = emaS[i]! - emaL[i]!;
      }
    }

    // 3. 计算DEA (DIF的EMA)
    final deaList = calculateEmaSeries(difList, m);

    // 4. 计算MACD柱 (根据配置决定是否启用柱状图)
    final macdList = List<double?>.filled(len, null);
    if (param.histogramEnabled) {
      for (int i = 0; i < len; i++) {
        final dif = difList[i];
        final dea = deaList[i];
        if (dif != null && dea != null) {
          macdList[i] = (dif - dea) * 2.0;
        }
      }
    }

    // 5. 保持时间升序写回。
    final finalDif = difList;
    final finalDea = deaList;
    final finalMacd = macdList;
    final finalEmaS = emaS;
    final finalEmaL = emaL;

    // 6. 根据配置存储计算结果
    // 布局: [dif?, dea?, macd?, emaS, emaL, dea] —— 后三位为增量递推锚点，
    // 不受线条开关影响始终存储（0~2 位按配置可置 null）。
    for (int i = 0; i < len; i++) {
      final dif = finalDif[i];
      final dea = finalDea[i];
      final macd = finalMacd[i];
      final emaSValue = finalEmaS[i];
      final emaLValue = finalEmaL[i];

      final hasInternal = emaSValue != null && emaLValue != null;

      // 📊 根据线条配置决定是否存储相应数据
      final shouldStoreDif = param.difLine.enabled && dif != null;
      final shouldStoreDea = param.deaLine.enabled && dea != null;
      final shouldStoreMacd = param.histogramEnabled && macd != null;

      if (shouldStoreDif || shouldStoreDea || shouldStoreMacd || hasInternal) {
        list[i].setList<double>(dataIndex, [
          shouldStoreDif ? dif : null,
          shouldStoreDea ? dea : null,
          shouldStoreMacd ? macd : null,
          emaSValue,
          emaLValue,
          dea,
        ]);
      } else if (reset) {
        list[i].clean(dataIndex);
      }
    }
  }

  /// 增量计算 [start, end) 区间的 MACD。
  ///
  /// list 按时间升序排列：
  /// - `emaS[i] = close[i]*kS + emaS[i-1]*(1-kS)`（emaL 同理）
  /// - `dif[i] = emaS[i] - emaL[i]`
  /// - `dea[i] = dif[i]*kM + dea[i-1]*(1-kM)`
  /// - `macd[i] = (dif[i] - dea[i]) * 2`
  ///
  /// index [start-1] 未被本次更新影响，以其内部值启动递推；
  /// 锚点缺失（seed 区/布局不符）时返回 false，由调用方回退全量。
  bool _tryIncrementalMacd(
    MACDParam param, {
    required int start,
    required int end,
  }) {
    final list = klineData.list;
    final anchorList = list[start - 1].macdList(dataIndex);
    if (anchorList == null || anchorList.length < 6) return false;
    final anchorEmaS = anchorList[3];
    final anchorEmaL = anchorList[4];
    final anchorDea = anchorList[5];
    if (anchorEmaS == null || anchorEmaL == null || anchorDea == null) return false;

    final multS = (2.0 / (param.s + 1));
    final multL = (2.0 / (param.l + 1));
    final multM = (2.0 / (param.m + 1));
    final multSComplement = 1.0 - multS;
    final multLComplement = 1.0 - multL;
    final multMComplement = 1.0 - multM;

    for (int i = start; i < end; i++) {
      final prevList = list[i - 1].macdList(dataIndex)!;
      final prevEmaS = prevList[3]!;
      final prevEmaL = prevList[4]!;
      final prevDea = prevList[5]!;

      final close = list[i].close;
      final emaSValue = close * multS + prevEmaS * multSComplement;
      final emaLValue = close * multL + prevEmaL * multLComplement;
      final dif = emaSValue - emaLValue;
      final dea = dif * multM + prevDea * multMComplement;
      final macd = (dif - dea) * 2.0;

      final shouldStoreDif = param.difLine.enabled;
      final shouldStoreDea = param.deaLine.enabled;
      final shouldStoreMacd = param.histogramEnabled;

      list[i].setList<double>(dataIndex, [
        shouldStoreDif ? dif : null,
        shouldStoreDea ? dea : null,
        shouldStoreMacd ? macd : null,
        emaSValue,
        emaLValue,
        dea,
      ]);
    }
    return true;
  }

  MinMax? calcuMacdMinmax(
    MACDParam param, {
    required int start,
    required int end,
  }) {
    if (!klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    MinMax? minmax;
    for (int i = start; i < end; i++) {
      final m = klineData.list[i];
      if (m.macdList(dataIndex) != null) {
        final dif = m.macdDif(dataIndex);
        final dea = m.macdDea(dataIndex);
        final macd = m.macdVal(dataIndex);

        if (param.difLine.enabled && dif != null) {
          if (minmax == null) {
            minmax = MinMax(max: dif, min: dif);
          } else {
            minmax.updateMinMaxBy(dif);
          }
        }

        if (param.deaLine.enabled && dea != null) {
          if (minmax == null) {
            minmax = MinMax(max: dea, min: dea);
          } else {
            minmax.updateMinMaxBy(dea);
          }
        }

        if (param.histogramEnabled && macd != null) {
          if (minmax == null) {
            minmax = MinMax(max: macd, min: macd);
          } else {
            minmax.updateMinMaxBy(macd);
          }
        }

        // 📏 如果启用零轴线，确保包含零点在范围内
        if (param.showZeroLine && minmax != null) {
          minmax.updateMinMaxBy(0.0);
        }
      }
    }
    return minmax;
  }
}
