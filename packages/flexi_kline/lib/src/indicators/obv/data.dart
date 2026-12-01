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

part of 'obv.dart';

@visibleForTesting
extension on FlexiCandleModel {
  /// slot 布局: [obvValue, ma0, ma1, ...]
  List<double?>? getObvList(int dataIndex, [int? slotLen]) => getTypedSlotList<double>(dataIndex, slotLen);

  double? getObvValue(int dataIndex) => getObvList(dataIndex)?.firstOrNull;

  bool isValidObv(int dataIndex) => getObvValue(dataIndex) != null;

  MinMax? getObvMinmax(int dataIndex) {
    return typedSlotListMinmax<double>(
      dataIndex,
      (num n) => n.toDouble(),
    );
  }
}

mixin ObvDataMixin<T extends OBVIndicator> on IndicatorCalculationScope<T> {
  OBVParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheObv(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// 从上一根已计算的 OBV 继续累积；历史插入时从最早蜡烛重算。
  void calcuAndCacheObv(
    OBVParam param, {
    int? start,
    int? end,
    bool reset = false,
  }) {
    if (klineData.isEmpty || !param.obvLine.enabled) return;
    final list = klineData.list;
    final len = list.length;
    final to = math.min(end ?? len, len);
    if (to <= 0) return;
    final requested = math.max(0, start ?? 0);
    var from = requested;
    if (reset || from == 0 || list[from - 1].getObvValue(dataIndex) == null) {
      from = 0;
    }
    if (reset) {
      for (final candle in list) {
        candle.cleanTypedSlot(dataIndex);
      }
    }
    var obv = from == 0 ? list[0].vol : list[from - 1].getObvValue(dataIndex)!;
    for (var i = from; i < to; i++) {
      if (i > 0) {
        if (list[i].close > list[i - 1].close) {
          obv += list[i].vol;
        } else if (list[i].close < list[i - 1].close) {
          obv -= list[i].vol;
        }
      }
      list[i].getObvList(dataIndex, param.slotLen)?[0] = obv;
    }
    for (var line = 0; line < param.enabledMALines.length; line++) {
      final period = param.enabledMALines[line].period;
      if (period <= 0 || period > to) continue;
      var sum = 0.0;
      final first = math.max(period - 1, from);
      for (var i = first - period + 1; i <= first; i++) {
        sum += list[i].getObvValue(dataIndex) ?? 0;
      }
      for (var i = first; i < to; i++) {
        if (i > first) {
          sum += (list[i].getObvValue(dataIndex) ?? 0) - (list[i - period].getObvValue(dataIndex) ?? 0);
        }
        list[i].getObvList(dataIndex, param.slotLen)?[line + 1] = sum / period;
      }
    }
  }

  MinMax? calcuObvMinmax(
    OBVParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    if (!param.obvLine.enabled || !klineData.checkStartAndEnd(start, end)) {
      return null;
    }

    final len = klineData.list.length;
    if (len < 2) return null;
    end = math.min(end, len);
    if (end <= start) return null;

    if (!klineData.list[end - 1].isValidObv(dataIndex)) {
      calcuAndCacheObv(param, start: 0, end: len);
    }

    MinMax? minmax;
    for (int i = start; i < end; i++) {
      final m = klineData.list[i];
      final mm = m.getObvMinmax(dataIndex);
      if (mm == null) continue;
      minmax ??= mm;
      minmax.updateMinMax(mm);
    }

    return minmax;
  }
}
