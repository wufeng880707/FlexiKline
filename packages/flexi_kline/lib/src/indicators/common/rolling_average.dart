import 'dart:math' as math;

import '../../data/kline_data.dart';
import '../../model/export.dart';

typedef CandleValueSelector = double Function(FlexiCandleModel candle);
typedef RollingAverageWriter =
    void Function(
      FlexiCandleModel candle,
      int paramIndex,
      double value,
    );

double? calculateWindowAverage(
  KlineData klineData,
  int index,
  int count,
  CandleValueSelector valueOf,
) {
  if (klineData.isEmpty) return null;
  final len = klineData.list.length;
  if (count <= 0 || index >= len || index - count + 1 < 0) return null;

  double sum = valueOf(klineData.list[index]);
  for (int i = index - count + 1; i < index; i++) {
    sum += valueOf(klineData.list[i]);
  }

  return sum / count;
}

void calculateRollingAverage({
  required KlineData klineData,
  required int count,
  required int paramIndex,
  required CandleValueSelector valueOf,
  required RollingAverageWriter write,
  required String logTag,
  required void Function(String msg) log,
  int? start,
  int? end,
}) {
  final list = klineData.list;
  final from = start ?? 0;
  final to = end ?? list.length;
  if (count <= 0 || from < 0 || to > list.length || from >= to) return;
  // The input is ordered oldest to newest. The first complete window ends at count - 1.
  // Rebase the sum periodically to limit floating point drift on long streams.
  var sum = 0.0;
  for (var i = math.max(0, from - count + 1); i < to; i++) {
    if (i == math.max(0, from - count + 1) || (i > from && (i - from) % 1024 == 0)) {
      sum = 0;
      for (var j = math.max(0, i - count + 1); j <= i; j++) {
        sum += valueOf(list[j]);
      }
    } else {
      sum += valueOf(list[i]);
      if (i >= count) sum -= valueOf(list[i - count]);
    }
    if (i >= math.max(from, count - 1)) write(list[i], paramIndex, sum / count);
  }
}

MinMax? calculateValueMinmax(
  KlineData klineData, {
  required CandleValueSelector valueOf,
  int? start,
  int? end,
}) {
  start ??= klineData.start;
  end ??= klineData.end;
  if (!klineData.checkStartAndEnd(start, end)) return null;

  var m = klineData.list[end - 1];
  var min = valueOf(m);
  var max = min;
  for (int i = end - 2; i >= start; i--) {
    m = klineData.list[i];
    final value = valueOf(m);
    max = value > max ? value : max;
    min = value < min ? value : min;
  }
  return MinMax(max: max, min: min);
}
