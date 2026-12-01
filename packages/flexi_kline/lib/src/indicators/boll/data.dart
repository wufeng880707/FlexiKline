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

part of 'boll.dart';

@visibleForTesting
extension CandleBollExt on FlexiCandleModel {
  List<double?>? bollList(int dataIndex) => getTypedSlotList<double>(dataIndex);

  double? bollMb(int dataIndex) {
    final list = bollList(dataIndex);
    if (list != null && list.length >= 3) return list[0];
    return null;
  }

  double? bollUp(int dataIndex) {
    final list = bollList(dataIndex);
    if (list != null && list.length >= 3) return list[1];
    return null;
  }

  double? bollDn(int dataIndex) {
    final list = bollList(dataIndex);
    if (list != null && list.length >= 3) return list[2];
    return null;
  }

  bool isValidBollData(int dataIndex) =>
      bollMb(dataIndex) != null && bollUp(dataIndex) != null && bollDn(dataIndex) != null;

  MinMax? bollMinmax(int dataIndex) {
    if (!isValidBollData(dataIndex)) return null;
    return MinMax(max: bollMb(dataIndex)!, min: bollMb(dataIndex)!)
      ..updateMinMaxBy(bollUp(dataIndex)!)
      ..updateMinMaxBy(bollDn(dataIndex)!);
  }
}

mixin BollDataMixin<T extends BOLLIndicator> on IndicatorCalculationScope<T> {
  BOLLParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheBoll(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// 计算BOLL指标值
  ///
  /// 使用滚动和/滚动平方和：`sum(i-1) = sum(i) - close(i-1+period) + close(i-1)`，
  /// 标准差用 `sqrt((sumSq - n*ma²)/n)`，将每根 O(period) 的重求和降为 O(1)。
  /// 该式在浮点下的舍入与逐项求和略有差异（<1e-9 量级），对显示精度无影响。
  void _calculateBoll(
    BOLLParam param, {
    required int start,
    required int end,
  }) {
    final len = klineData.list.length;
    final period = param.periods.period;
    if (period > len || !klineData.checkStartAndEnd(start, end)) return;
    logd('calculateBoll [end:$end ~ start:$start] period:$period');

    final first = math.max(start, period - 1);
    if (first >= end) return;
    var sum = 0.0;
    var sumSq = 0.0;
    for (var j = first - period + 1; j <= first; j++) {
      final close = klineData.list[j].close;
      sum += close;
      sumSq += close * close;
    }
    for (var i = first; i < end; i++) {
      if (i > first) {
        final outC = klineData.list[i - period].close;
        final inC = klineData.list[i].close;
        sum += inC - outC;
        sumSq += inC * inC - outC * outC;
      }
      final mean = sum / period;
      final variance = math.max(0.0, sumSq / period - mean * mean);
      final deviation = math.sqrt(variance) * param.periods.stdDev;
      final slot = klineData.list[i].getOrInitList<double>(dataIndex, 3);
      slot[0] = mean;
      slot[1] = mean + deviation;
      slot[2] = mean - deviation;
    }
  }

  void calcuAndCacheBoll(
    BOLLParam calcParam, {
    required int start,
    required int end,
    bool reset = false,
  }) {
    if (klineData.isEmpty) return;
    _calculateBoll(
      calcParam,
      start: start,
      end: end,
    );
  }

  /// 计算并缓存BOLL数据.
  /// 如果[start]和[end]指定了, 只计算[start] ~ [end]区间内的BOLL值.
  /// 否则, 从当前可视区域的[start] ~ [end]开始计算.
  MinMax? calcuBollMinmax(
    BOLLParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    if (!klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    if (end <= math.max(start, param.periods.period - 1)) return null;
    if (!klineData.list[end - 1].isValidBollData(dataIndex)) {
      calcuAndCacheBoll(param, start: 0, end: klineData.list.length);
    }
    MinMax? minmax;
    for (var i = start; i < end; i++) {
      final current = klineData.list[i].bollMinmax(dataIndex);
      if (current == null) continue;
      minmax ??= MinMax(max: current.max, min: current.min);
      minmax.updateMinMax(current);
    }
    return minmax;
  }
}
