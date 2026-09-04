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

/// Function throttling helpers.
library;

import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('throttleOnFps', () {
    testWidgets('runs nullary callback once per frame', (tester) async {
      var calls = 0;
      final throttled = () {
        calls++;
      }.throttleOnFps;

      throttled();
      throttled();
      throttled();

      expect(calls, 1);

      await tester.pump();
      throttled();

      expect(calls, 2);
    });

    testWidgets('keeps latest unary argument for next frame', (tester) async {
      final values = <int>[];
      final throttled = (int value) {
        values.add(value);
      }.throttleOnFps;

      throttled(1);
      throttled(2);
      throttled(3);

      expect(values, <int>[1]);

      await tester.pump();

      expect(values, <int>[1, 3]);
    });

    testWidgets('keeps latest binary arguments for next frame', (tester) async {
      final values = <(int, String)>[];
      final throttled = (int value, String label) {
        values.add((value, label));
      }.throttleOnFps;

      throttled(1, 'a');
      throttled(2, 'b');
      throttled(3, 'c');

      expect(values, <(int, String)>[(1, 'a')]);

      await tester.pump();

      expect(values, <(int, String)>[(1, 'a'), (3, 'c')]);
    });
  });
}
