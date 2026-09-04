import 'dart:convert';

import 'package:example/src/repo/okx_ws.dart';
import 'package:flexi_formatter/date_time.dart';
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('maps kline spec to OKX candle channel', () {
    final spec = KlineSpec(
      symbol: 'BTC-USDT',
      interval: FlexiTimeInterval(15, TimeUnit.minute),
    );

    expect(spec.okxCandleChannel, 'candle15m');
  });

  test('ignores non-candle websocket messages', () {
    expect(parseOkxKlineWsCandles('pong'), isEmpty);
    expect(
      parseOkxKlineWsCandles(
        jsonEncode({
          'event': 'subscribe',
          'arg': {'channel': 'candle15m', 'instId': 'BTC-USDT'},
        }),
      ),
      isEmpty,
    );
  });

  test('parses candle websocket payload', () {
    final candles = parseOkxKlineWsCandles(
      jsonEncode({
        'arg': {'channel': 'candle15m', 'instId': 'BTC-USDT'},
        'data': [
          [
            '1597026383085',
            '8533.02',
            '8553.74',
            '8527.17',
            '8548.26',
            '45247',
            '529.58',
            null,
            '0'
          ],
        ],
      }),
    );

    expect(candles, hasLength(1));
    expect(candles.first.timestamp, 1597026383085);
    expect(candles.first.open, '8533.02');
    expect(candles.first.high, '8553.74');
    expect(candles.first.low, '8527.17');
    expect(candles.first.close, '8548.26');
    expect(candles.first.volume, '45247');
    expect(candles.first.turnover, '529.58');
    expect(candles.first.confirmed, isFalse);
  });
}
