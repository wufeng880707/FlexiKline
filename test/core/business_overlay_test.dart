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

library;

import 'dart:ui' as ui;

import 'package:flexi_formatter/date_time.dart' show TimeUnit;
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BusinessOverlayBinding', () {
    test('drag end keeps editing state bound to updated manager object', () async {
      final scenario = ControllerScenario(
        config: FakeFlexiKlineConfiguration(
          mainIndicatorDefaultSize: const Size(400, 300),
        ),
      );
      addTearDown(scenario.dispose);

      const spec = KlineSpec(
        symbol: 'BTC-USDT',
        interval: FlexiTimeInterval(1, TimeUnit.minute),
        precision: 2,
      );
      await scenario.initWithData(
        spec,
        await genRandomCandleList(count: 20, interval: spec.interval),
      );

      final controller = scenario.controller;
      controller.addBusinessOverlay(
        _TestBusinessOverlay(id: 'overlay-1', hitDy: 40),
      );
      controller.onBusinessOverlayAction = (event) {
        controller.updateBusinessOverlay(
          _TestBusinessOverlay(id: event.object.id, hitDy: 80),
        );
      };

      expect(controller.onBusinessOverlayTap(const Offset(10, 40)), isTrue);
      expect(controller.businessOverlayState.isEditing, isTrue);

      final firstDrag = GestureData.pan(const Offset(10, 40));
      expect(controller.onBusinessOverlayDragStart(firstDrag), isTrue);
      controller.onBusinessOverlayDragUpdate(
        firstDrag..update(const Offset(10, 80)),
      );
      controller.onBusinessOverlayDragEndAction();

      expect(controller.businessOverlayState.isEditing, isTrue);
      expect(
        (controller.businessOverlayState.object! as _TestBusinessOverlay).hitDy,
        80,
      );

      final secondDrag = GestureData.pan(const Offset(10, 80));
      expect(controller.onBusinessOverlayDragStart(secondDrag), isTrue);
    });

    test('chart horizontal pan repaints business overlay geometry while overlays exist', () async {
      final scenario = ControllerScenario(
        config: FakeFlexiKlineConfiguration(
          mainIndicatorDefaultSize: const Size(400, 300),
        ),
      );
      addTearDown(scenario.dispose);

      const spec = KlineSpec(
        symbol: 'BTC-USDT',
        interval: FlexiTimeInterval(1, TimeUnit.minute),
        precision: 2,
      );
      await scenario.initWithData(
        spec,
        await genRandomCandleList(count: 80, interval: spec.interval),
        canvasWidth: 400,
      );

      final controller = scenario.controller;
      controller.addBusinessOverlay(
        _TestBusinessOverlay(id: 'overlay-1', hitDy: 40),
      );

      var geometryRepaintCount = 0;
      controller.repaintBusinessOverlayGeometry.addListener(() {
        geometryRepaintCount++;
      });

      final pan = GestureData.pan(const Offset(200, 100))..update(const Offset(220, 100));
      controller.onChartMove(pan);

      expect(geometryRepaintCount, 1);

      controller.onPanEnd();

      expect(geometryRepaintCount, 2);
    });

    test('clamped inertial pan still repaints business overlay geometry while y-axis smoothing converges', () async {
      final scenario = ControllerScenario(
        config: FakeFlexiKlineConfiguration(
          mainIndicatorDefaultSize: const Size(400, 300),
        ),
      );
      addTearDown(scenario.dispose);

      const spec = KlineSpec(
        symbol: 'BTC-USDT',
        interval: FlexiTimeInterval(1, TimeUnit.minute),
        precision: 2,
      );
      await scenario.initWithData(
        spec,
        await genRandomCandleList(count: 80, interval: spec.interval),
        canvasWidth: 400,
      );

      final controller = scenario.controller;
      controller
        ..paintDxOffset = controller.maxPaintDxOffset
        ..addBusinessOverlay(
          _TestBusinessOverlay(id: 'overlay-1', hitDy: 40),
        );

      var geometryRepaintCount = 0;
      controller.repaintBusinessOverlayGeometry.addListener(() {
        geometryRepaintCount++;
      });

      final pan = GestureData.pan(const Offset(200, 100))..update(const Offset(220, 100));
      controller.onChartMove(pan, 0.5);

      expect(controller.paintDxOffset, controller.maxPaintDxOffset);
      expect(
        geometryRepaintCount,
        1,
        reason: '惯性到达边界后 offset 被 clamp，但主图 min/max 仍在平滑收敛；'
            'BusinessOverlay 依赖同一套 valueToDy 映射，必须同步刷新。',
      );
    });

    test('normal state tap on invisible action area selects instead of closing', () async {
      final scenario = ControllerScenario(
        config: FakeFlexiKlineConfiguration(
          mainIndicatorDefaultSize: const Size(400, 300),
        ),
      );
      addTearDown(scenario.dispose);

      const spec = KlineSpec(
        symbol: 'BTC-USDT',
        interval: FlexiTimeInterval(1, TimeUnit.minute),
        precision: 2,
      );
      await scenario.initWithData(
        spec,
        await genRandomCandleList(count: 20, interval: spec.interval),
      );

      final controller = scenario.controller;
      final actions = <BusinessOverlayActionEvent>[];
      controller
        ..addBusinessOverlay(
          _TestBusinessOverlay(
            id: 'overlay-1',
            hitDy: 40,
            hitArea: BusinessOverlayHitArea.close,
          ),
        )
        ..onBusinessOverlayAction = actions.add;

      expect(controller.onBusinessOverlayTap(const Offset(10, 40)), isTrue);
      expect(controller.businessOverlayState.isEditing, isTrue);
      expect(controller.businessOverlayState.object?.id, 'overlay-1');
      expect(actions, isEmpty);

      expect(controller.onBusinessOverlayTap(const Offset(10, 40)), isTrue);
      expect(actions.single.action, BusinessOverlayAction.close);
      expect(controller.businessOverlayState.isNormal, isTrue);
    });

    test('position normal paint shows tp/sl lines without selected controls', () {
      final queriedPrices = <double>[];
      final overlay = PositionOverlay(
        data: const PositionData(
          positionId: 'position-1',
          side: PositionSide.long,
          entryPrice: 100,
          quantity: 1,
          tpPrice: 120,
          slPrice: 80,
        ),
      );
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);

      overlay.paintNormal(canvas, _overlayContext(queriedPrices: queriedPrices));
      recorder.endRecording().dispose();

      expect(queriedPrices, [100, 120, 80]);
    });

    test('position hidden tp/sl controls only hit after selected', () {
      final overlay = PositionOverlay(
        data: const PositionData(
          positionId: 'position-1',
          side: PositionSide.long,
          entryPrice: 100,
          quantity: 1,
          tpPrice: 120,
          slPrice: 80,
        ),
      );

      final normalCtx = _overlayContext();
      final editCtx = _overlayContext(isEditing: true);

      expect(
        overlay.hitTest(const Offset(16, 80), normalCtx)?.area,
        BusinessOverlayHitArea.line,
      );
      expect(
        overlay.hitTest(const Offset(16, 80), editCtx)?.area,
        BusinessOverlayHitArea.dragHandle,
      );
      expect(
        overlay.hitTest(const Offset(16, 100), normalCtx)?.area,
        BusinessOverlayHitArea.line,
      );
      expect(
        overlay.hitTest(const Offset(16, 100), editCtx)?.area,
        BusinessOverlayHitArea.dragHandle,
      );
    });

    test('pending order hidden controls only hit after selected', () {
      final overlay = PendingOrderOverlay(
        data: const PendingOrderData(
          id: 'order-1',
          side: OrderSide.buy,
          price: 100,
          quantity: 1,
        ),
      );

      final normalCtx = _overlayContext();
      final editCtx = _overlayContext(isEditing: true);
      final closePosition = Offset(normalCtx.chartRect.right - 16, 100);

      expect(
        overlay.hitTest(const Offset(16, 100), normalCtx)?.area,
        BusinessOverlayHitArea.line,
      );
      expect(
        overlay.hitTest(const Offset(16, 100), editCtx)?.area,
        BusinessOverlayHitArea.dragHandle,
      );
      expect(
        overlay.hitTest(closePosition, normalCtx)?.area,
        BusinessOverlayHitArea.line,
      );
      expect(
        overlay.hitTest(closePosition, editCtx)?.area,
        BusinessOverlayHitArea.close,
      );
    });
  });
}

BusinessOverlayPaintContext _overlayContext({
  bool isEditing = false,
  List<double>? queriedPrices,
}) {
  return BusinessOverlayPaintContext(
    chartRect: const Rect.fromLTWH(0, 0, 300, 200),
    precision: 1,
    valueToDy: (value) {
      queriedPrices?.add(value.toDouble());
      return 200 - value.toDouble();
    },
    dyToValue: (dy) => FlexiNum.fromNum(200 - dy),
    isEditing: isEditing,
  );
}

class _TestBusinessOverlay extends BusinessOverlayObject {
  _TestBusinessOverlay({
    required this.id,
    required this.hitDy,
    this.hitArea = BusinessOverlayHitArea.line,
  });

  @override
  final String id;

  final double hitDy;
  final BusinessOverlayHitArea hitArea;

  @override
  BusinessOverlayType get type => BusinessOverlayType.pendingOrder;

  @override
  BusinessOverlayHitResult? hitTest(
    Offset position,
    BusinessOverlayPaintContext ctx,
  ) {
    if ((position.dy - hitDy).abs() > 1) return null;
    return BusinessOverlayHitResult(
      objectId: id,
      area: hitArea,
    );
  }

  @override
  void onDragStart(Offset position, BusinessOverlayPaintContext ctx) {}

  @override
  void onDragUpdate(Offset position, Offset delta, Rect chartRect) {}

  @override
  BusinessOverlayDragResult? onDragEnd(BusinessOverlayPaintContext ctx) {
    return BusinessOverlayDragResult(value: FlexiNum.fromNum(80));
  }

  @override
  void onDragCancel() {}

  @override
  void paintDragging(Canvas canvas, BusinessOverlayPaintContext ctx) {}

  @override
  void paintEditing(Canvas canvas, BusinessOverlayPaintContext ctx) {}

  @override
  void paintNormal(Canvas canvas, BusinessOverlayPaintContext ctx) {}
}
