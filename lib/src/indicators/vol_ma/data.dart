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

part of 'vol_ma.dart';

@visibleForTesting
extension on FlexiCandleModel {
  List<FlexiNum?>? getVolMaList(int dataIndex, [int? paramLen]) {
    return getTypedSlotList<FlexiNum>(dataIndex, paramLen);
  }

  bool isValidVolMaList(int dataIndex) => hasAnyTypedSlotValue<FlexiNum>(dataIndex);

  MinMax? getVolMaListMinmax(int dataIndex) => typedSlotListMinmax<FlexiNum>(dataIndex, (value) => value);

  void cleanVolMa(int dataIndex) => cleanTypedSlot(dataIndex);
}

mixin VolmaDataMixin<T extends VolMaIndicator> on IndicatorCalculationScope<T> {
  VolMaParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheVolMa(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// 计算 [index] 位置的 [count] 个数据的Ma指标.
  FlexiNum? calcuVolMa(
    int index,
    int count,
  ) =>
      calculateWindowAverage(klineData, index, count, (m) => m.vol);

  void _calculateVolMa(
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
      valueOf: (m) => m.vol,
      write: (m, index, value) {
        m.getVolMaList(dataIndex, paramLen)?[index] = value;
      },
      logTag: 'calculateVolMa',
      log: logd,
      start: start,
      end: end,
    );
  }

  void calcuAndCacheVolMa(
    VolMaParam param, {
    required int start,
    required int end,
    bool reset = false,
  }) {
    final enabledLines = param.enabledLines;
    if (klineData.isEmpty || enabledLines.isEmpty) return;

    if (reset) {
      for (final m in klineData.list) {
        m.cleanVolMa(dataIndex);
      }
    }

    final paramLen = enabledLines.length;
    for (int i = 0; i < paramLen; i++) {
      final lineConfig = enabledLines[i];
      if (lineConfig.period <= 0) continue; // 跳过无效周期

      _calculateVolMa(
        lineConfig.period,
        paramIndex: i,
        paramLen: paramLen,
        start: math.max(0, start - lineConfig.period), // 补起上一次未算数据
        end: end,
      );
    }
  }

  MinMax? calcuVolMaMinmax(
    VolMaParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    if (param.enabledLines.isEmpty || !klineData.checkStartAndEnd(start, end)) {
      return null;
    }
    final len = klineData.list.length;

    final int? minPeriod = param.minPeriod;
    if (minPeriod == null || len < minPeriod) return null; // 数据不足，直接返回
    end = math.min(len - minPeriod, end - 1);

    if (end < start) return null;
    if (!klineData.list[end].isValidVolMaList(dataIndex)) {
      calcuAndCacheVolMa(param, start: 0, end: len);
    }

    MinMax? minmax;
    for (int i = end; i >= start; i--) {
      final m = klineData.list[i];
      minmax ??= m.getVolMaListMinmax(dataIndex);
      minmax?.updateMinMax(m.getVolMaListMinmax(dataIndex));
    }
    return minmax;
  }

  MinMax? calculateVolMinmax({
    int? start,
    int? end,
  }) =>
      calculateValueMinmax(
        klineData,
        valueOf: (m) => m.vol,
        start: start,
        end: end,
      );
}
