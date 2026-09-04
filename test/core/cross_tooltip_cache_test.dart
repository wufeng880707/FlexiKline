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

import 'dart:ui' as ui;

import 'package:decimal/decimal.dart';
import 'package:flexi_formatter/date_time.dart' show TimeUnit;
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/support.dart';

const _spec = KlineSpec(symbol: 'TOOLTIP', interval: FlexiTimeInterval(1, TimeUnit.minute));

List<CandleModel> _candles() => List.generate(
      20,
      (i) => CandleModel(
        timestamp: 1000 - i,
        open: Decimal.fromInt(100 + i),
        high: Decimal.fromInt(110 + i),
        low: Decimal.fromInt(90 + i),
        close: Decimal.fromInt(105 + i),
        volume: Decimal.fromInt(1000 + i),
      ),
    );

void main() {
  testWidgets('cross tooltip labels are cached within one crossing session', (tester) async {
    final scene = ControllerScenario();
    addTearDown(scene.dispose);
    await scene.initWithData(_spec, _candles(), canvasWidth: 400);
    scene.controller.flushPendingKlineData();
    await tester.pumpAndSettle();

    var labelCalls = 0;
    scene.controller.onCrossI18nTooltipLabels = () {
      labelCalls++;
      return defaultTooltipLabels;
    };

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    addTearDown(() => recorder.endRecording().dispose());

    final dx = scene.controller.indexToDx(3)!;
    final dy = scene.controller.mainChartRect.center.dy;
    scene.controller.paintTooltip(canvas, Offset(dx, dy));
    scene.controller.paintTooltip(canvas, Offset(dx, dy + 1));

    expect(labelCalls, 1);

    final nextDx = scene.controller.indexToDx(4)!;
    scene.controller.paintTooltip(canvas, Offset(nextDx, dy));

    expect(labelCalls, 1, reason: 'label map is cached for the crossing session; info list cache misses by index');
  });
}
