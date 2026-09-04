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

import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/support.dart';

typedef _DrawBuilder = DrawObject Function(Overlay overlay, DrawConfig config);

final Map<FlexiDrawType, _DrawBuilder> _drawObjectBuilders = {
  const FlexiDrawType('trendLine', 2): TrendLineDrawObject.new,
  const FlexiDrawType('trendAngle', 2): TrendAngleDrawObject.new,
  const FlexiDrawType('crossLine', 1): CrossLineDrawObject.new,
  const FlexiDrawType('horizontalLine', 1): HorizontalLineDrawObject.new,
  const FlexiDrawType('horizontalRayLine', 2): HorizontalRayLineDrawObject.new,
  const FlexiDrawType('horizontalTrendLine', 2): HorizontalTrendLineDrawObject.new,
  const FlexiDrawType('verticalLine', 1): VerticalLineDrawObject.new,
  const FlexiDrawType('extendedTrendLine', 2): ExtendedTrendLineDrawObject.new,
  const FlexiDrawType('arrowLine', 2): ArrowLineDrawObject.new,
  const FlexiDrawType('rayLine', 2): RayLineDrawObject.new,
  const FlexiDrawType('priceLine', 1): PriceLineDrawObject.new,
  const FlexiDrawType('parallelChannel', 3): ParalleChannelDrawObject.new,
  const FlexiDrawType('rectangle', 2): RectangleDrawObject.new,
  const FlexiDrawType('fibRetracement', 2): FibRetracementDrawObject.new,
  const FlexiDrawType('fibExpansion', 3): FibExpansionDrawObject.new,
  const FlexiDrawType('fibFans', 2): FibFansDrawObject.new,
};

void main() {
  test('all built-in draw objects support point init, point edit, and overlay JSON round-trip', () {
    expect(_drawObjectBuilders, hasLength(16));

    final context = _DrawObjectsContext();
    const config = DrawConfig();

    for (final entry in _drawObjectBuilders.entries) {
      final type = entry.key;
      final overlay = Overlay(
        id: type.hashCode,
        key: 'TEST-1day',
        type: type,
        line: config.drawLine,
        points: List.generate(
          type.steps,
          (index) => Point(
            index: index,
            ts: (index + 1) * 1000,
            value: FlexiNum.fromNum((index + 1) * 10),
          ),
        ),
      );
      final object = entry.value(overlay, config);
      addTearDown(object.dispose);

      expect(object.steps, type.steps, reason: type.id);
      expect(object.initPoints(context), isTrue, reason: type.id);
      expect(object.isEditing, isTrue, reason: type.id);

      final firstPoint = object.points.first!;
      expect(firstPoint.offset.isFinite, isTrue, reason: type.id);
      expect(object.hitTestPoint(context, firstPoint.offset), same(firstPoint), reason: type.id);

      object.onUpdateDrawPoint(firstPoint, const Offset(50, 60));
      expect(firstPoint.offset.isFinite, isTrue, reason: type.id);

      final json = overlay.toJson();
      final restored = Overlay.fromJson(json);
      expect(restored.id, overlay.id, reason: type.id);
      expect(restored.key, overlay.key, reason: type.id);
      expect(restored.type, type, reason: type.id);
      expect(restored.steps, type.steps, reason: type.id);
      expect(json['points'], hasLength(type.steps), reason: type.id);
    }
  });
}

class _DrawObjectsContext extends FakePaintContext implements DrawContext {
  @override
  DrawConfig get drawConfig => const DrawConfig();

  @override
  KlineData get klineData => KlineData.empty;

  @override
  Rect get canvasRect => const Rect.fromLTWH(0, 0, 320, 240);

  @override
  Rect get mainRect => const Rect.fromLTWH(0, 0, 320, 200);

  @override
  Rect get timeRect => const Rect.fromLTWH(0, 200, 320, 40);

  @override
  MagnetMode get drawMagnet => MagnetMode.normal;

  @override
  FlexiCandleModel? dxToCandle(double dx) => null;

  @override
  int? dxToIndex(double dx) => dx.round();

  @override
  int? dxToTimestamp(double dx) => dx.round();

  @override
  double? indexToDx(int index, {bool check = false}) => index.toDouble();

  @override
  double? timestampToDx(int ts) => ts / 10;

  @override
  double valueToDy(FlexiNum value, {bool correct = false}) => 200 - value.toDouble();

  @override
  FlexiNum? dyToValue(double dy, {bool check = false}) => FlexiNum.fromNum(200 - dy);
}
