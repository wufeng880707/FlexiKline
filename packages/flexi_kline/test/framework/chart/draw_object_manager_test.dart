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

import 'package:flexi_formatter/flexi_formatter.dart';
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/support.dart';

const _spec = KlineSpec(
  symbol: 'DRAW',
  interval: FlexiTimeInterval(1, TimeUnit.day),
);

void main() {
  test('removeDrawObject persists each removal', () {
    final configuration = _CountingDrawConfiguration();
    final manager = OverlayDrawObjectManager(configuration: configuration);
    manager.onSymbolChanged(_spec, const DrawConfig());

    final first = _object(1);
    final second = _object(2);
    final third = _object(3);
    manager.addDrawObject(first);
    manager.addDrawObject(second);
    manager.addDrawObject(third);

    final removedFirst = manager.removeDrawObject(first);
    final removedSecond = manager.removeDrawObject(second);

    expect(removedFirst, isTrue);
    expect(removedSecond, isTrue);
    expect(manager.overlayObjectList, [third]);
    expect(configuration.drawOverlaySaveCount, 2);
    expect(configuration.savedDrawOverlayLengths, [2, 1]);
  });
}

TestDrawObject _object(int id) {
  return TestDrawObject(
    Overlay(
      id: id,
      key: _spec.symbol,
      type: testDrawLineType,
      line: const LineConfig(),
      points: List<Point?>.filled(testDrawLineType.steps, null),
    ),
    const DrawConfig(),
  );
}

class _CountingDrawConfiguration extends FakeFlexiKlineConfiguration {
  int drawOverlaySaveCount = 0;
  final savedDrawOverlayLengths = <int>[];

  @override
  Future<bool> setConfig(String key, Map<String, dynamic> value) async {
    if (key.contains(drawOverlayListConfigKey) && value.containsKey(drawOverlayListKey)) {
      drawOverlaySaveCount++;
      final list = value[drawOverlayListKey];
      savedDrawOverlayLengths.add(list is List ? list.length : -1);
    }
    return super.setConfig(key, value);
  }
}
