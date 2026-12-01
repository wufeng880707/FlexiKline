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

part of 'ema.dart';

@visibleForTesting
extension CandleEmaExt on FlexiCandleModel {
  List<double?>? getEmaList(int dataIndex) => getTypedSlotList<double>(dataIndex);

  bool isValidEmaList(int dataIndex) => hasAnyTypedSlotValue<double>(dataIndex);

  void cleanEma(int dataIndex) => cleanTypedSlot(dataIndex);
}

mixin EmaDataMixin<T extends EMAIndicator> on IndicatorCalculationScope<T> {
  EmaParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheEma(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  void calcuAndCacheEma(
    EmaParam param, {
    required int start,
    required int end,
    bool reset = false,
  }) {
    final enabledLines = param.enabledLines;
    if (klineData.isEmpty || enabledLines.isEmpty) return;

    final list = klineData.list;
    final len = list.length;

    if (reset) {
      for (final m in list) {
        m.cleanEma(dataIndex);
      }
    }

    // 获取最大周期，确保有足够的数据
    final maxPeriod = param.maxPeriod;
    if (maxPeriod == null || len < maxPeriod) return;

    // updateLatest 仅改写尾段；以 start - 1 的已存 EMA 为锚点。
    if (!reset && start > 0 && _tryIncrementalEma(enabledLines, start: start, end: end)) {
      return;
    }

    // 蜡烛按时间升序排列。
    final closeValues = list.map((c) => c.close).toList();

    // 为每个启用的EMA线计算EMA
    final emaResults = <List<double?>>[];
    for (final lineConfig in enabledLines) {
      if (lineConfig.period <= 0) continue; // 跳过无效周期
      final emaResult = calculateEmaSeries(closeValues, lineConfig.period);
      emaResults.add(emaResult);
    }

    // 按原始下标写回每条线的计算结果。
    for (int i = 0; i < len; i++) {
      final emaValues = <double?>[];
      bool hasValidData = false;

      for (int j = 0; j < emaResults.length; j++) {
        final emaValue = emaResults[j][i];
        emaValues.add(emaValue);
        if (emaValue != null) {
          hasValidData = true;
        }
      }

      if (hasValidData) {
        list[i].setList(dataIndex, emaValues);
      } else {
        if (reset) {
          list[i].clean(dataIndex);
        }
      }
    }
  }

  /// 增量计算 [start, end) 区间的 EMA。
  ///
  /// list 按时间升序排列，EMA 从旧到新递推：
  /// `ema[i] = close[i] * k + ema[i-1] * (1 - k)`。
  /// index [start-1] 是本次更新未触及的锚点；
  /// 任一线在锚点处无值（seed 未到达或布局不符）时返回 false，由调用方回退全量。
  bool _tryIncrementalEma(
    List<EMALineConfig> enabledLines, {
    required int start,
    required int end,
  }) {
    final list = klineData.list;

    // 布局校验：全量路径只存储 period>0 的线，锚点列表长度必须一致。
    final validLines = [
      for (final line in enabledLines)
        if (line.period > 0) line,
    ];
    if (validLines.isEmpty) return false;
    final anchorList = list[start - 1].getEmaList(dataIndex);
    if (anchorList == null || anchorList.length != validLines.length) return false;
    for (final anchor in anchorList) {
      if (anchor == null) return false;
    }

    final multipliers = [
      for (final line in validLines) (2.0 / (line.period + 1)),
    ];
    final multiplierComplements = [
      for (final multiplier in multipliers) 1.0 - multiplier,
    ];

    // 从旧到新递推，上一根蜡烛保存当前递推锚点。
    for (int i = start; i < end; i++) {
      final prevList = list[i - 1].getEmaList(dataIndex)!;
      final close = list[i].close;
      final emaValues = <double?>[
        for (int j = 0; j < validLines.length; j++) close * multipliers[j] + prevList[j]! * multiplierComplements[j],
      ];
      list[i].setList(dataIndex, emaValues);
    }
    return true;
  }

  MinMax? calcuEmaMinmax(
    EmaParam param, {
    required int start,
    required int end,
  }) {
    final enabledLines = param.enabledLines;
    if (enabledLines.isEmpty || !klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    final len = klineData.list.length;
    final maxPeriod = param.maxPeriod;
    if (maxPeriod == null || len < maxPeriod) return null;

    // 确保 end 在有效范围内
    end = end.clamp(0, len);

    // 确保数据已计算，使用安全的索引检查
    final checkIndex = (end > 0 ? end - 1 : 0).clamp(0, len - 1);
    if (!klineData.list[checkIndex].isValidEmaList(dataIndex)) {
      calcuAndCacheEma(param, start: 0, end: len);
    }

    MinMax? minmax;
    for (int i = start; i < end; i++) {
      final m = klineData.list[i];
      if (m.isValidEmaList(dataIndex)) {
        for (final emaValue in m.getEmaList(dataIndex)!) {
          if (emaValue != null) {
            minmax ??= MinMax(max: emaValue, min: emaValue);
            minmax.updateMinMaxBy(emaValue);
          }
        }
      }
    }
    return minmax;
  }
}
