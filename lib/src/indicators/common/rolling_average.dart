import 'dart:math' as math;

import '../../data/kline_data.dart';
import '../../model/export.dart';
import '../../types.dart';

typedef CandleValueSelector = FlexiNum Function(FlexiCandleModel candle);
typedef RollingAverageWriter = void Function(
  FlexiCandleModel candle,
  int paramIndex,
  FlexiNum value,
);

FlexiNum? calculateWindowAverage(
  KlineData klineData,
  int index,
  int count,
  CandleValueSelector valueOf,
) {
  if (klineData.isEmpty) return null;
  final len = klineData.list.length;
  if (count <= 0 || index < 0 || index + count > len) return null;

  FlexiNum sum = valueOf(klineData.list[index]);
  for (int i = index + 1; i < index + count; i++) {
    sum += valueOf(klineData.list[i]);
  }

  return sum.divNum(count);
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
  if (klineData.computeMode == ComputeMode.fast) {
    _calculateRollingAverageFast(
      klineData: klineData,
      count: count,
      paramIndex: paramIndex,
      valueOf: valueOf,
      write: write,
      logTag: logTag,
      log: log,
      start: start,
      end: end,
    );
    return;
  }
  _calculateRollingAverageAccurate(
    klineData: klineData,
    count: count,
    paramIndex: paramIndex,
    valueOf: valueOf,
    write: write,
    logTag: logTag,
    log: log,
    start: start,
    end: end,
  );
}

void _calculateRollingAverageAccurate({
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
  final len = klineData.list.length;
  start ??= klineData.start;
  end ??= klineData.end;
  if (count > len || !klineData.checkStartAndEnd(start, end)) return;
  log('$logTag [end:$end ~ start:$start] count:$count');

  end = math.min(len - count, end - 1);
  if (end < start) return;

  var m = klineData.list[end];
  FlexiNum sum = valueOf(m);
  for (int i = end + 1; i < end + count; i++) {
    sum += valueOf(klineData.list[i]);
  }
  write(m, paramIndex, sum.divNum(count));

  for (int i = end - 1; i >= start; i--) {
    m = klineData.list[i];
    sum = sum - valueOf(klineData.list[i + count]) + valueOf(m);
    write(m, paramIndex, sum.divNum(count));
  }
}

void _calculateRollingAverageFast({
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
  final len = klineData.list.length;
  start ??= klineData.start;
  end ??= klineData.end;
  if (count > len || !klineData.checkStartAndEnd(start, end)) return;
  log('${logTag}Fast [end:$end ~ start:$start] count:$count');

  end = math.min(len - count, end - 1);
  if (end < start) return;

  var sum = _sumFast(klineData, end, end + count, valueOf);
  var m = klineData.list[end];
  write(m, paramIndex, FlexiNum.fromNum(sum / count));

  var stepsSinceRebase = 0;
  for (int i = end - 1; i >= start; i--) {
    m = klineData.list[i];
    stepsSinceRebase++;
    if (stepsSinceRebase >= 1024) {
      sum = _sumFast(klineData, i, i + count, valueOf);
      stepsSinceRebase = 0;
    } else {
      sum += valueOf(m).toDouble() - valueOf(klineData.list[i + count]).toDouble();
    }
    write(m, paramIndex, FlexiNum.fromNum(sum / count));
  }
}

double _sumFast(
  KlineData klineData,
  int start,
  int end,
  CandleValueSelector valueOf,
) {
  var sum = 0.0;
  var compensation = 0.0;
  for (int i = start; i < end; i++) {
    final y = valueOf(klineData.list[i]).toDouble() - compensation;
    final t = sum + y;
    compensation = (t - sum) - y;
    sum = t;
  }
  return sum;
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
