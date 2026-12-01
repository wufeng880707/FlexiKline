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

part of 'rsi.dart';

@visibleForTesting
extension on FlexiCandleModel {
  List<double?>? getRsiList(int dataIndex, [int? paramLen]) {
    return getTypedSlotList<double>(dataIndex, paramLen);
  }

  bool isValidRsi(int dataIndex, [int? lineCount]) {
    final list = getRsiList(dataIndex);
    if (list == null) return false;
    final count = lineCount == null ? list.length : math.min(lineCount, list.length);
    for (int i = 0; i < count; i++) {
      if (list[i] != null) return true;
    }
    return false;
  }

  MinMax? getRsiMinmax(int dataIndex, int lineCount) {
    final list = getRsiList(dataIndex);
    if (list == null) return null;

    MinMax? minmax;
    final count = math.min(lineCount, list.length);
    for (int i = 0; i < count; i++) {
      final value = list[i];
      if (value == null) continue;
      final flexiValue = (value);
      minmax ??= MinMax(max: flexiValue, min: flexiValue);
      minmax.updateMinMaxBy(flexiValue);
    }
    return minmax;
  }
}

/// RSI 多周期共用的 slot 布局工具。
///
/// slot 布局: [rsi0, rsi1, ..., avgGain0, avgLoss0, prevClose0, avgGain1, ...]。
/// 每条启用线占 4 个槽位：rsi 值、Wilder 平滑 avgGain/avgLoss、前收盘 prevClose，
/// 后三者为增量递推锚点（Wilder 平滑是有记忆的，重新播种会产生边界偏差）。
@visibleForTesting
extension RsiSlotExt on FlexiCandleModel {
  double? getRsiAnchor(int dataIndex, int lineIndex, int lineCount, int part) {
    final list = getList<double>(dataIndex);
    if (list == null) return null;
    final idx = lineCount + lineIndex * 3 + part;
    return idx < list.length ? list[idx] : null;
  }

  void setRsiAnchors(
    int dataIndex,
    int lineIndex,
    int lineCount, {
    required double? avgGain,
    required double? avgLoss,
    required double? prevClose,
  }) {
    final list = getRsiList(dataIndex, lineCount * 4);
    if (list == null) return;
    final base = lineCount + lineIndex * 3;
    if (base + 2 >= list.length) return;
    list[base] = avgGain;
    list[base + 1] = avgLoss;
    list[base + 2] = prevClose;
  }
}

mixin RsiDataMixin<T extends RSIIndicator> on IndicatorCalculationScope<T> {
  RsiParam get calcParam => indicator.calcParam;

  void computeIndicatorData(Range range, {bool reset = false}) {
    calcuAndCacheRsi(
      calcParam,
      start: range.start,
      end: range.end,
      reset: reset,
    );
  }

  /// Wilder RSI over ascending candles. Restore the previous computed candle
  /// when possible so a latest-candle update only recalculates the changed end.
  void _calculateRsi(
    int count, {
    required int paramIndex,
    required int paramLen,
    required int start,
    required int end,
  }) {
    final candles = klineData.list;
    if (count <= 0 || candles.length <= count) return;
    final limit = math.min(end, candles.length);
    var first = 1;
    double gainSum = 0;
    double lossSum = 0;
    double? avgGain;
    double? avgLoss;
    if (start > count) {
      final prev = candles[start - 1];
      avgGain = prev.getRsiAnchor(dataIndex, paramIndex, paramLen, 0);
      avgLoss = prev.getRsiAnchor(dataIndex, paramIndex, paramLen, 1);
      if (avgGain != null && avgLoss != null) first = start;
    }
    for (var i = first; i < limit; i++) {
      final diff = candles[i].close - candles[i - 1].close;
      final gain = math.max(0.0, diff);
      final loss = math.max(0.0, -diff);
      if (avgGain == null || avgLoss == null) {
        gainSum += gain;
        lossSum += loss;
        if (i < count) continue;
        avgGain = gainSum / count;
        avgLoss = lossSum / count;
      } else {
        avgGain = (avgGain * (count - 1) + gain) / count;
        avgLoss = (avgLoss * (count - 1) + loss) / count;
      }
      final value = avgLoss == 0 ? (avgGain == 0 ? 0.0 : 100.0) : 100 - 100 / (1 + avgGain / avgLoss);
      candles[i].getRsiList(dataIndex, paramLen * 4)![paramIndex] = value;
      candles[i].setRsiAnchors(
        dataIndex,
        paramIndex,
        paramLen,
        avgGain: avgGain,
        avgLoss: avgLoss,
        prevClose: candles[i].close,
      );
    }
  }

  void calcuAndCacheRsi(
    RsiParam param, {
    int? start,
    int? end,
    bool reset = false,
  }) {
    if (klineData.isEmpty || param.enabledLines.isEmpty) return;
    final enabledLines = param.enabledLines;
    if (reset) {
      for (final candle in klineData.list) {
        candle.cleanTypedSlot(dataIndex);
      }
    }
    final paramLen = enabledLines.length;
    for (int i = 0; i < paramLen; i++) {
      final lineConfig = enabledLines[i];
      _calculateRsi(
        lineConfig.period,
        paramIndex: i,
        paramLen: paramLen,
        start: math.max(0, (start ?? klineData.start) - lineConfig.period), // 补起上一次未算数据
        end: end ?? klineData.end,
      );
    }
  }

  MinMax? calcuRsiMinmax(
    RsiParam param, {
    int? start,
    int? end,
  }) {
    start ??= klineData.start;
    end ??= klineData.end;
    final enabledLines = param.enabledLines;
    if (enabledLines.isEmpty || !klineData.checkStartAndEnd(start, end)) return null;
    final len = klineData.list.length;

    final int? minPeriod = param.minPeriod;
    if (minPeriod == null || len < minPeriod) return null; // 数据不足，直接返回
    end = math.min(len, end);
    if (end <= start) return null; // 区间非法，直接返回

    final lineCount = enabledLines.length;
    if (!klineData.list[end - 1].isValidRsi(dataIndex, lineCount)) {
      calcuAndCacheRsi(param, start: 0, end: len);
    }

    MinMax? minmax;
    for (int i = start; i < end; i++) {
      final m = klineData.list[i];
      minmax ??= m.getRsiMinmax(dataIndex, lineCount);
      minmax?.updateMinMax(m.getRsiMinmax(dataIndex, lineCount));
    }

    // 如果启用参考线，需要考虑参考线的范围
    if (param.reference.enabled) {
      minmax ??= MinMax(
        min: (param.reference.oversold),
        max: (param.reference.overbought),
      );
      minmax.updateMinMax(
        MinMax(
          min: (param.reference.oversold),
          max: (param.reference.overbought),
        ),
      );
    }

    return minmax;
  }
}
