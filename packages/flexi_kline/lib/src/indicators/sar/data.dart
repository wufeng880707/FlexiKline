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

part of 'sar.dart';

@visibleForTesting
extension CandleSarExt on FlexiCandleModel {
  List<double?>? sarList(int dataIndex) => getTypedSlotList<double>(dataIndex);

  double? sarValue(int dataIndex) {
    final list = sarList(dataIndex);
    return (list != null && list.isNotEmpty) ? list[0] : null;
  }

  int? sarFlag(int dataIndex) {
    final list = sarList(dataIndex);
    return (list != null && list.length > 1) ? list[1]?.toDouble().toInt() : null;
  }

  /// SAR 计算的极值点（EP），增量递推的中间状态之一（反转帧为 null）。
  double? sarEp(int dataIndex) {
    final list = sarList(dataIndex);
    return (list != null && list.length > 2) ? list[2] : null;
  }

  /// SAR 计算的加速因子（AF），增量递推的中间状态之一。
  double? sarAf(int dataIndex) {
    final list = sarList(dataIndex);
    return (list != null && list.length > 3) ? list[3]?.toDouble() : null;
  }

  /// 下一帧趋势方向（1=上涨 0=下跌），增量恢复用（flag=0 的反转帧无法从 flag 判断方向）。
  int? sarDir(int dataIndex) {
    final list = sarList(dataIndex);
    return (list != null && list.length > 4) ? list[4]?.toDouble().toInt() : null;
  }

  /// slot 布局: [sar, flag, ep, af, dir]，ep/af/dir 为增量递推锚点。
  void setSar(
    int dataIndex,
    double? sar,
    int? flag, {
    double? ep,
    double? af,
    int? dir,
  }) {
    final list = getOrInitList<double>(dataIndex, 5);
    list[0] = sar;
    list[1] = flag?.toDouble();
    list[2] = ep;
    list[3] = af != null ? (af) : null;
    list[4] = dir?.toDouble();
  }

  bool isValidSarData(int dataIndex) => sarValue(dataIndex) != null && sarFlag(dataIndex) != null;

  void cleanSar(int dataIndex) => cleanTypedSlot(dataIndex);
}

mixin SarDataMixin<T extends SARIndicator> on IndicatorCalculationScope<T> {
  SARParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheSar(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// 按时间升序递推 SAR；上一根的 EP、AF 和方向作为增量锚点。
  void _calculateSar(SARParam param, {required int start, required int end}) {
    final candles = klineData.list;
    if (!param.isValid(candles.length) || !klineData.checkStartAndEnd(start, end)) return;
    var first = start;
    double sar;
    double? ep;
    double af;
    bool rising;
    if (first > 0 &&
        candles[first - 1].sarValue(dataIndex) != null &&
        candles[first - 1].sarAf(dataIndex) != null &&
        candles[first - 1].sarDir(dataIndex) != null) {
      final anchor = candles[first - 1];
      sar = anchor.sarValue(dataIndex)!;
      ep = anchor.sarEp(dataIndex);
      af = anchor.sarAf(dataIndex)!;
      rising = anchor.sarDir(dataIndex) == 1;
    } else {
      first = 0;
      final initial = candles[0];
      rising = candles.length > 1 && candles[1].high > initial.high;
      sar = rising ? initial.low : initial.high;
      ep = rising ? initial.high : initial.low;
      af = param.periods.start;
      initial.setSar(dataIndex, sar, rising ? 1 : -1, ep: ep, af: af, dir: rising ? 1 : 0);
      first = 1;
    }
    for (var i = first; i < end; i++) {
      final current = candles[i];
      final previous = candles[i - 1];
      var flag = rising ? 1 : -1;
      if (rising) {
        if (ep == null || current.high > ep) {
          ep = current.high;
          af = math.min(af + param.periods.step, param.periods.max);
        }
        sar += (ep - sar) * af;
        sar = math.min(sar, previous.low);
        if (current.low < sar) {
          sar = ep;
          flag = 0;
          af = param.periods.start;
          ep = null;
          rising = false;
        }
      } else {
        if (ep == null || current.low < ep) {
          ep = current.low;
          af = math.min(af + param.periods.step, param.periods.max);
        }
        sar += (ep - sar) * af;
        sar = math.max(sar, previous.high);
        if (current.high > sar) {
          sar = ep;
          flag = 0;
          af = param.periods.start;
          ep = null;
          rising = true;
        }
      }
      current.setSar(dataIndex, sar, flag, ep: ep, af: af, dir: rising ? 1 : 0);
    }
  }

  void calcuAndCacheSar(SARParam param, {required int start, required int end, bool reset = false}) {
    if (klineData.isEmpty) return;
    _calculateSar(param, start: reset ? 0 : start, end: end);
  }

  /// 计算并缓存SAR数据.
  /// 如果[start]和[end]指定了, 只计算[start] ~ [end]区间内的SAR值.
  /// 否则, 从当前可视区域的[start] ~ [end]开始计算.
  MinMax? calcuSarMinmax(
    SARParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    if (!klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    final int endIndex = end - 1;
    if (end <= start) return null;
    if (!klineData.list[endIndex].isValidSarData(dataIndex)) {
      calcuAndCacheSar(param, start: 0, end: klineData.list.length);
    }

    MinMax? minmax;
    for (int i = start; i <= endIndex; i++) {
      final m = klineData.list[i];
      final sarVal = m.sarValue(dataIndex);
      if (sarVal != null) {
        minmax ??= MinMax.same(sarVal);
        minmax.updateMinMaxBy(sarVal);
      }
    }
    return minmax;
  }
}
