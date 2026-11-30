import 'package:decimal/decimal.dart';
import 'package:example/src/providers/pending_order_provider.dart';
import 'package:example/src/providers/tp_sl_provider.dart';
import 'package:example/src/providers/trade_mark_provider.dart';
import 'package:flexi_formatter/date_time.dart';
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

const _interval = FlexiTimeInterval(15, TimeUnit.minute);
const _spec = KlineSpec(
  symbol: 'BTC-USDT',
  interval: _interval,
  precision: 1,
);

List<CandleModel> _latestFirstCandles(int count) {
  const baseTs = 1700000000000;
  final step = _interval.milliseconds;
  return List.generate(count, (index) {
    final center = 80000 - index * 8;
    return CandleModel(
      timestamp: baseTs - index * step,
      open: Decimal.parse((center - 20).toString()),
      high: Decimal.parse((center + 80).toString()),
      low: Decimal.parse((center - 80).toString()),
      close: Decimal.parse((center + 20).toString()),
      volume: Decimal.parse((100 + index).toString()),
    );
  });
}

KlineData _unpaintedKlineData() {
  final data = KlineData(_spec);
  data.replace(_latestFirstCandles(100), slotCount: 0);
  expect(data.canPaintChart, isFalse);
  return data;
}

({double min, double max}) _latestWindowRange(KlineData data) {
  final latestWindow = data.list.take(60);
  var min = latestWindow.first.low.toDouble();
  var max = latestWindow.first.high.toDouble();
  for (final candle in latestWindow.skip(1)) {
    final low = candle.low.toDouble();
    final high = candle.high.toDouble();
    if (low < min) min = low;
    if (high > max) max = high;
  }
  return (min: min, max: max);
}

void main() {
  group('business mock data', () {
    test('generates trade marks before the first chart paint range is ready',
        () {
      final data = _unpaintedKlineData();

      final marks = createTestTradeMarks(data);

      expect(marks, isNotEmpty);
      final latestTimestamps =
          data.list.take(80).map((candle) => candle.ts).toSet();
      expect(
        marks.every((mark) => latestTimestamps.contains(mark.timestamp)),
        isTrue,
      );
    });

    test('generates pending orders in the latest price window', () {
      final data = _unpaintedKlineData();
      final range = _latestWindowRange(data);

      final orders = createTestPendingOrders(data);

      expect(orders, isNotEmpty);
      expect(
        orders.every(
            (order) => order.price >= range.min && order.price <= range.max),
        isTrue,
      );
    });

    test('generates positions and TP/SL in the latest price window', () {
      final data = _unpaintedKlineData();
      final range = _latestWindowRange(data);

      final positions = createTestPositions(data);

      expect(positions, isNotEmpty);
      for (final position in positions) {
        expect(position.entryPrice, inInclusiveRange(range.min, range.max));
        expect(position.tpPrice, inInclusiveRange(range.min, range.max));
        expect(position.slPrice, inInclusiveRange(range.min, range.max));
      }
    });
  });
}
