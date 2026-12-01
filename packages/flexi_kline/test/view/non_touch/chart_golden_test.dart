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

import 'package:flexi_formatter/flexi_formatter.dart' show TimeUnit;
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/support.dart';

const _spec = KlineSpec(symbol: 'GOLDEN', interval: FlexiTimeInterval(1, TimeUnit.minute));

void main() {
  testWidgets('baseline candle chart rendering stays stable', (tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 360));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final controller = createChartController(
      mainIndicatorDefaultSize: const Size(420, 320),
    );
    controller.switchKlineData(_spec);
    controller.replaceKlineData(_spec, genFlatCandleList(count: 40));

    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: RepaintBoundary(
            key: const ValueKey('golden-chart'),
            child: SizedBox(
              width: 420,
              height: 360,
              child: FlexiKlineWidget(
                controller: controller,
                candle: TestCandleIndicator(),
                time: TestTimeIndicator(),
                isTouchDevice: true,
              ),
            ),
          ),
        ),
      ),
    );

    await pumpUntilChart(
      tester,
      () => controller.isMounted && controller.mainChartWidth > 0 && controller.klineData.isNotEmpty,
      'golden chart layout',
    );
    await tester.pump();

    await expectLater(
      find.byKey(const ValueKey('golden-chart')),
      matchesGoldenFile('../goldens/baseline_candle_chart.png'),
    );

    await disposeChart(tester, controller);
  });
}
