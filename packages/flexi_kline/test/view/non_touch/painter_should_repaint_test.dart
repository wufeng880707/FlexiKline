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
import 'package:flutter_test/flutter_test.dart';

import '../../support/support.dart';

void main() {
  group('FlexiKline painters shouldRepaint', () {
    test('same controller does not repaint through widget delegate diff', () {
      final controller = FlexiKlineController(
        configuration: FakeFlexiKlineConfiguration(),
      );
      addTearDown(controller.dispose);

      expect(GridPainter(controller: controller).shouldRepaint(GridPainter(controller: controller)), isFalse);
      expect(ChartPainter(controller: controller).shouldRepaint(ChartPainter(controller: controller)), isFalse);
      expect(
        BusinessOverlayPainter(controller: controller).shouldRepaint(BusinessOverlayPainter(controller: controller)),
        isFalse,
      );
      expect(DrawPainter(controller: controller).shouldRepaint(DrawPainter(controller: controller)), isFalse);
      expect(CrossPainter(controller: controller).shouldRepaint(CrossPainter(controller: controller)), isFalse);
    });

    test('different controller repaints through widget delegate diff', () {
      final oldController = FlexiKlineController(
        configuration: FakeFlexiKlineConfiguration(),
      );
      final newController = FlexiKlineController(
        configuration: FakeFlexiKlineConfiguration(),
      );
      addTearDown(oldController.dispose);
      addTearDown(newController.dispose);

      expect(
        GridPainter(controller: newController).shouldRepaint(GridPainter(controller: oldController)),
        isTrue,
      );
      expect(
        ChartPainter(controller: newController).shouldRepaint(ChartPainter(controller: oldController)),
        isTrue,
      );
      expect(
        BusinessOverlayPainter(
          controller: newController,
        ).shouldRepaint(BusinessOverlayPainter(controller: oldController)),
        isTrue,
      );
      expect(
        DrawPainter(controller: newController).shouldRepaint(DrawPainter(controller: oldController)),
        isTrue,
      );
      expect(
        CrossPainter(controller: newController).shouldRepaint(CrossPainter(controller: oldController)),
        isTrue,
      );
    });
  });
}
