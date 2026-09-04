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

import 'package:decimal/decimal.dart';
import 'package:flexi_formatter/date_time.dart' show TimeUnit;
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/support.dart';

const _spec = KlineSpec(symbol: 'KNOWN', interval: FlexiTimeInterval(1, TimeUnit.day));

void main() {
  test('MA period 3 matches known window averages', () {
    final scene = _scene([
      MAIndicator(
        height: defaultMainIndicatorHeight,
        tipsPadding: EdgeInsets.zero,
        calcParam: const MaParam(
          lines: [MALineConfig(id: 'ma3', period: 3)],
        ),
      ),
    ]);
    addTearDown(scene.dispose);

    final values = _computeFlexiSlot(scene, const ComputedIndicatorKey('ma'));

    _expectFlexiColumn(values, 0, const [9, 8, 7, 6, 5, 4, 3, 2, null, null]);
  });

  test('EMA period 3 matches known seeded EMA values', () {
    final scene = _scene([
      EMAIndicator(
        height: defaultMainIndicatorHeight,
        tipsPadding: EdgeInsets.zero,
        calcParam: const EmaParam(
          lines: [EMALineConfig(id: 'ema3', period: 3)],
        ),
      ),
    ]);
    addTearDown(scene.dispose);

    final values = _computeFlexiSlot(scene, const ComputedIndicatorKey('ema'));

    _expectFlexiColumn(values, 0, const [9, 8, 7, 6, 5, 4, 3, 2, null, null]);
  });

  test('BOLL period 3 matches known middle/upper/lower bands', () {
    final scene = _scene([
      BOLLIndicator(
        height: defaultMainIndicatorHeight,
        tipsPadding: EdgeInsets.zero,
        calcParam: const BOLLParam(
          periods: BOLLPeriodsConfig(period: 3, stdDev: 2),
        ),
      ),
    ]);
    addTearDown(scene.dispose);

    final values = _computeFlexiSlot(scene, const ComputedIndicatorKey('boll'));
    const spread = 1.632993161855452;

    _expectFlexiColumn(values, 0, const [9, 8, 7, 6, 5, 4, 3, 2, null, null]);
    _expectFlexiColumn(values, 1, const [
      10.632993161855452,
      9.632993161855452,
      8.632993161855452,
      7.632993161855452,
      6.632993161855452,
      5.632993161855452,
      4.632993161855452,
      3.632993161855452,
      null,
      null,
    ]);
    _expectFlexiColumn(values, 2, const [
      9 - spread,
      8 - spread,
      7 - spread,
      6 - spread,
      5 - spread,
      4 - spread,
      3 - spread,
      2 - spread,
      null,
      null,
    ]);
  });

  test('OBV matches known cumulative volume direction', () {
    final scene = _scene([
      OBVIndicator(
        height: defaultMainIndicatorHeight,
        tipsPadding: EdgeInsets.zero,
        calcParam: const OBVParam(),
      ),
    ]);
    addTearDown(scene.dispose);

    final values = _computeDoubleSlot(scene, const ComputedIndicatorKey('obv'));

    _expectDoubleColumn(values, 0, const [550, 450, 360, 280, 210, 150, 100, 60, 30, 10]);
  });

  test('RSI visible minmax ignores incremental anchor slots', () {
    const key = ComputedIndicatorKey('rsi');
    final scene = _scene([
      RSIIndicator(
        height: defaultSubIndicatorHeight,
        tipsPadding: EdgeInsets.zero,
        calcParam: const RsiParam(
          lines: [
            RSILineConfig(id: 'rsi2', period: 2, color: Color(0xFFFF9800)),
            RSILineConfig(id: 'rsi3', period: 3, color: Color(0xFF2196F3)),
          ],
        ),
      ),
    ]);
    addTearDown(scene.dispose);

    final calculator = scene.manager.getCalculator(key)!;
    calculator.compute(scene.data, scene.data.computableRange, reset: true);

    final paintObject = scene.manager.mainPaintObject.children.firstWhere(
      (object) => object.key == key,
    );
    final minmax = paintObject.computeVisibleMinMax(0, scene.data.list.length - 1)!;

    expect(minmax.min.toDouble(), greaterThanOrEqualTo(0));
    expect(minmax.max.toDouble(), lessThanOrEqualTo(100));
  });
}

_KnownScene _scene(List<Indicator> indicators) {
  final manager = IndicatorPaintObjectManager(
    configuration: FakeFlexiKlineConfiguration(mainChildren: {
      for (final indicator in indicators) indicator.key,
    }),
  );
  final data = KlineData(_spec);
  manager.mountIndicators(
    candle: TestCandleIndicator(),
    time: TestTimeIndicator(),
    mainIndicators: indicators,
    subIndicators: const [],
    context: _KnownPaintContext(data),
  );
  data.replace(_knownCandles(), slotCount: manager.computedDataCapacity);
  return _KnownScene(data: data, manager: manager);
}

List<List<FlexiNum?>?> _computeFlexiSlot(
  _KnownScene scene,
  ComputedIndicatorKey key,
) {
  final calculator = scene.manager.getCalculator(key)!;
  final dataIndex = (calculator as dynamic).dataIndex as int;
  calculator.compute(scene.data, scene.data.computableRange, reset: true);
  return [
    for (final candle in scene.data.list) candle.getList<FlexiNum>(dataIndex),
  ];
}

List<List<double?>?> _computeDoubleSlot(
  _KnownScene scene,
  ComputedIndicatorKey key,
) {
  final calculator = scene.manager.getCalculator(key)!;
  final dataIndex = (calculator as dynamic).dataIndex as int;
  calculator.compute(scene.data, scene.data.computableRange, reset: true);
  return [
    for (final candle in scene.data.list) candle.getList<double>(dataIndex),
  ];
}

void _expectFlexiColumn(
  List<List<FlexiNum?>?> values,
  int slotIndex,
  List<num?> expected,
) {
  for (int i = 0; i < expected.length; i++) {
    final actual = values[i]?[slotIndex]?.toDouble();
    final target = expected[i]?.toDouble();
    if (target == null) {
      expect(actual, isNull, reason: 'slot[$i][$slotIndex]');
    } else {
      expect(values[i]?.length, greaterThan(slotIndex), reason: 'slot[$i] length');
      expect(actual, closeTo(target, 1e-9), reason: 'slot[$i][$slotIndex]');
    }
  }
}

void _expectDoubleColumn(
  List<List<double?>?> values,
  int slotIndex,
  List<num?> expected,
) {
  for (int i = 0; i < expected.length; i++) {
    final actual = values[i]?[slotIndex];
    final target = expected[i]?.toDouble();
    if (target == null) {
      expect(actual, isNull, reason: 'slot[$i][$slotIndex]');
    } else {
      expect(values[i]?.length, greaterThan(slotIndex), reason: 'slot[$i] length');
      expect(actual, closeTo(target, 1e-9), reason: 'slot[$i][$slotIndex]');
    }
  }
}

List<CandleModel> _knownCandles() {
  return List.generate(10, (index) {
    final value = 10 - index;
    return CandleModel(
      timestamp: 1000 - index,
      open: Decimal.fromInt(value),
      high: Decimal.fromInt(value),
      low: Decimal.fromInt(value),
      close: Decimal.fromInt(value),
      volume: Decimal.fromInt(value * 10),
    );
  });
}

final class _KnownScene {
  const _KnownScene({
    required this.data,
    required this.manager,
  });

  final KlineData data;
  final IndicatorPaintObjectManager manager;

  void dispose() {
    data.dispose();
    manager.dispose();
  }
}

final class _KnownPaintContext extends FakePaintContext {
  _KnownPaintContext(this._data);

  final KlineData _data;

  @override
  KlineData get klineData => _data;
}
