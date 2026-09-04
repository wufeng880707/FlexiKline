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

part of 'ma.dart';

@visibleForTesting
extension on FlexiCandleModel {
  List<FlexiNum?>? getMaList(int dataIndex, [int? paramLen]) {
    return getTypedSlotList<FlexiNum>(dataIndex, paramLen);
  }

  bool isValidMaList(int dataIndex) {
    return hasAnyTypedSlotValue<FlexiNum>(dataIndex);
  }

  MinMax? getMaListMinmax(int dataIndex) {
    return typedSlotListMinmax<FlexiNum>(dataIndex, (value) => value);
  }

  void cleanMa(int dataIndex) => cleanTypedSlot(dataIndex);
}

mixin MaDataMixin<T extends MAIndicator> on IndicatorCalculationScope<T> {
  MaParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheMa(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// 计算 [index] 位置的 [count] 个数据的Ma指标.
  FlexiNum? calcuMa(
    int index,
    int count,
  ) =>
      calculateWindowAverage(klineData, index, count, (m) => m.close);

  void _calculateMa(
    int count, {
    required int paramIndex,
    required int paramLen,
    int? start,
    int? end,
  }) {
    calculateRollingAverage(
      klineData: klineData,
      count: count,
      paramIndex: paramIndex,
      valueOf: (m) => m.close,
      write: (m, index, value) {
        m.getMaList(dataIndex, paramLen)?[index] = value;
      },
      logTag: 'calculateMa',
      log: logd,
      start: start,
      end: end,
    );
  }

  void calcuAndCacheMa(
    MaParam param, {
    required int start,
    required int end,
    bool reset = false,
  }) {
    final enabledLines = param.enabledLines;
    if (klineData.isEmpty || enabledLines.isEmpty) return;

    if (reset) {
      for (final m in klineData.list) {
        m.cleanMa(dataIndex);
      }
    }

    final paramLen = enabledLines.length;
    for (int i = 0; i < paramLen; i++) {
      final lineConfig = enabledLines[i];
      if (lineConfig.period <= 0) continue; // 跳过无效周期

      _calculateMa(
        lineConfig.period,
        paramIndex: i,
        paramLen: paramLen,
        start: math.max(0, start - lineConfig.period), // 补起上一次未算数据
        end: end,
      );
    }
  }

  /// 计算并缓存MA数据.
  /// 如果[start]和[end]指定了, 只计算[start] ~ [end]区间内的MA值.
  /// 否则, 从当前可视区域的[start] ~ [end]开始计算.
  MinMax? calcuMaMinmax(
    MaParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    final enabledLines = param.enabledLines;
    if (enabledLines.isEmpty || !klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    final len = klineData.list.length;

    final int? minPeriod = param.minPeriod;
    if (minPeriod == null || len < minPeriod) return null; // 数据不足，直接返回
    end = math.min(len - minPeriod, end - 1);
    if (end < start) return null; // 区间非法，直接返回

    if (!klineData.list[end].isValidMaList(dataIndex)) {
      calcuAndCacheMa(param, start: 0, end: len);
    }
    MinMax? minmax;
    FlexiCandleModel m;
    for (int i = end; i >= start; i--) {
      m = klineData.list[i];
      minmax ??= m.getMaListMinmax(dataIndex);
      minmax?.updateMinMax(m.getMaListMinmax(dataIndex));
    }
    return minmax;
  }
}
