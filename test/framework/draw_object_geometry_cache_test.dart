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

/// DrawObject 坐标缓存。
library;

import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/support.dart';

void main() {
  group('DrawObject geometry cache', () {
    test('reuses initialized point offsets while geometry is unchanged', () {
      final context = _FakeDrawContext();
      final object = _newDrawObject();
      _completeObject(object);

      expect(object.initPoints(context), isTrue);
      expect(context.timestampToDxCount, 2);
      expect(context.valueToDyCount, 2);
      expect(object.hasPointsGeometryCache, isTrue);

      expect(object.initPoints(context), isTrue);
      expect(context.timestampToDxCount, 2);
      expect(context.valueToDyCount, 2);
    });

    test('invalidates cache when viewport sample changes', () {
      final context = _FakeDrawContext();
      final object = _newDrawObject();
      _completeObject(object);

      expect(object.initPoints(context), isTrue);
      context.panStamp = 10;

      expect(object.initPoints(context), isTrue);
      expect(context.timestampToDxCount, 4);
      expect(context.valueToDyCount, 4);
    });

    test('invalidates cache when a point offset is edited', () {
      final context = _FakeDrawContext();
      final object = _newDrawObject();
      _completeObject(object);

      expect(object.initPoints(context), isTrue);
      object.onUpdateDrawPoint(object.points.first!, const Offset(12, 34));

      expect(object.hasPointsGeometryCache, isFalse);
      expect(object.initPoints(context), isTrue);
      expect(context.timestampToDxCount, 4);
      expect(context.valueToDyCount, 4);
    });

    test('clamps drawing input to the main chart rect', () {
      final context = _FakeDrawContext();

      expect(context.magneticSnap(const Offset(-12, 260)), Offset(0, context.mainRect.bottom));
      expect(context.magneticSnap(const Offset(360, -20)), Offset(context.mainRect.right, 0));
    });

    test('persists clamped drawing point data', () {
      final context = _FakeDrawContext();
      final point = Point(index: 0, offset: const Offset(400, -20));

      expect(context.updateDrawPointData(point), isTrue);

      expect(point.offset, Offset(context.mainRect.right, context.mainRect.top));
      expect(point.ts, context.mainRect.right.round());
      expect(point.value.toDouble(), 200);
    });

    test('clamps whole-object drag delta without reshaping points', () {
      final context = _FakeDrawContext();
      final points = [
        Point(index: 0, offset: const Offset(10, 20)),
        Point(index: 1, offset: const Offset(300, 180)),
      ];

      expect(
        context.clampDrawObjectMoveDelta(points, const Offset(50, 60)),
        const Offset(20, 20),
      );
      expect(
        context.clampDrawObjectMoveDelta(points, const Offset(-50, -60)),
        const Offset(-10, -20),
      );
    });
  });
}

TestDrawObject _newDrawObject() {
  final overlay = Overlay.fromType(
    key: 'cache-test',
    type: testDrawLineType,
    line: const LineConfig(),
  );
  return TestDrawObject(overlay, const DrawConfig());
}

void _completeObject(TestDrawObject object) {
  object.addPointer(
    Point(
      index: 0,
      ts: 1000,
      value: FlexiNum.fromNum(10),
      offset: Offset.zero,
    ),
  );
  object.addPointer(
    Point(
      index: 1,
      ts: 2000,
      value: FlexiNum.fromNum(20),
      offset: Offset.zero,
    ),
  );
}

class _FakeDrawContext extends FakePaintContext implements DrawContext {
  int timestampToDxCount = 0;
  int valueToDyCount = 0;
  int panStamp = 0;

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
  int? dxToTimestamp(double dx) => dx.round() + panStamp;

  @override
  double? indexToDx(int index, {bool check = false}) => index.toDouble();

  @override
  double? timestampToDx(int ts) {
    timestampToDxCount++;
    return ts / 10;
  }

  @override
  double valueToDy(FlexiNum value, {bool correct = false}) {
    valueToDyCount++;
    return 200 - value.toDouble();
  }

  @override
  FlexiNum? dyToValue(double dy, {bool check = false}) {
    return FlexiNum.fromNum(200 - dy);
  }
}
