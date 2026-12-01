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

import 'dart:math';

import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/support.dart';

void main() {
  test('subPaintObjects getter reuses iterable view and preserves order', () {
    final scenario =
        ManagerScenario(
            Random(1),
            config: FakeFlexiKlineConfiguration(
              subKeys: {
                directKey(1),
                directKey(2),
              },
            ),
          )
          ..declareSub([
            direct(1, 10),
            direct(2, 20),
          ])
          ..mount();
    addTearDown(scenario.manager.dispose);

    final first = scenario.manager.subPaintObjects;
    final second = scenario.manager.subPaintObjects;

    expect(identical(first, second), isTrue);
    expect(
      first.map((object) => object.key),
      [
        timeIndicatorKey,
        directKey(1),
        directKey(2),
      ],
    );
  });
}
