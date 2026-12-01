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

part of 'kdj.dart';

@visibleForTesting
extension CandleKdjExt on FlexiCandleModel {
  List<double?>? kdjList(int dataIndex) => getTypedSlotList<double>(dataIndex);

  double? kdjK(int dataIndex) {
    final list = kdjList(dataIndex);
    if (list != null && list.length >= 3) return list[0];
    return null;
  }

  double? kdjD(int dataIndex) {
    final list = kdjList(dataIndex);
    if (list != null && list.length >= 3) return list[1];
    return null;
  }

  double? kdjJ(int dataIndex) {
    final list = kdjList(dataIndex);
    if (list != null && list.length >= 3) return list[2];
    return null;
  }

  bool isValidKdjData(int dataIndex) => kdjK(dataIndex) != null && kdjD(dataIndex) != null && kdjJ(dataIndex) != null;

  MinMax? kdjMinmax(int dataIndex) {
    if (!isValidKdjData(dataIndex)) return null;
    return MinMax(max: kdjK(dataIndex)!, min: kdjK(dataIndex)!)
      ..updateMinMaxBy(kdjD(dataIndex)!)
      ..updateMinMaxBy(kdjJ(dataIndex)!);
  }
}

mixin KdjDataMixin<T extends KDJIndicator> on IndicatorCalculationScope<T> {
  KDJParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheKdj(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// 计算KDJ指标值
  ///
  /// 窗口 high/low 使用单调双端队列（O(N)）代替每根蜡烛的 O(kPeriod) 重扫。
  /// 队列元素为 [index, value]：maxQueue 维护窗口内递减的 high 候选，
  /// minQueue 维护窗口内递增的 low 候选；窗口 [i, i+kPeriod) 向新端滑动。
  void _calculateKdj(
    KDJParam param, {
    required int start,
    required int end,
  }) {
    final list = klineData.list;
    final len = list.length;
    final kPeriod = param.calculation.kPeriod;
    if (kPeriod > len || !klineData.checkStartAndEnd(start, end)) return;
    logd('calculateKdj [end:$end ~ start:$start] kPeriod:$kPeriod');

    final first = math.max(start, kPeriod - 1);
    if (first >= end) return;
    final dPeriod = param.calculation.dPeriod;
    final jPeriod = param.calculation.jPeriod;
    for (var i = first; i < end; i++) {
      var high = list[i].high;
      var low = list[i].low;
      for (var j = i - kPeriod + 1; j < i; j++) {
        high = math.max(high, list[j].high);
        low = math.min(low, list[j].low);
      }
      final rsv = high == low ? 50.0 : (list[i].close - low) / (high - low) * 100;
      final previous = i > 0 ? list[i - 1] : null;
      final k = ((previous?.kdjK(dataIndex) ?? 50.0) * (dPeriod - 1) + rsv) / dPeriod;
      final d = ((previous?.kdjD(dataIndex) ?? 50.0) * (jPeriod - 1) + k) / jPeriod;
      final slot = list[i].getOrInitList<double>(dataIndex, 3);
      slot[0] = k;
      slot[1] = d;
      slot[2] = 3 * k - 2 * d;
    }
  }

  void calcuAndCacheKdj(
    KDJParam calcParam, {
    required int start,
    required int end,
    bool reset = false,
  }) {
    if (klineData.isEmpty) return;
    _calculateKdj(
      calcParam,
      start: start,
      end: end,
    );
  }

  /// 计算并缓存KDJ数据.
  /// 如果[start]和[end]指定了, 只计算[start] ~ [end]区间内的KDJ值.
  /// 否则, 从当前可视区域的[start] ~ [end]开始计算.
  MinMax? calcuKdjMinmax(
    KDJParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    if (!klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    if (end <= math.max(start, param.calculation.kPeriod - 1)) return null;
    if (!klineData.list[end - 1].isValidKdjData(dataIndex)) {
      calcuAndCacheKdj(param, start: 0, end: klineData.list.length);
    }
    MinMax? minmax;
    for (var i = start; i < end; i++) {
      final current = klineData.list[i].kdjMinmax(dataIndex);
      if (current == null) continue;
      minmax ??= MinMax(max: current.max, min: current.min);
      minmax.updateMinMax(current);
    }
    return minmax;
  }
}
