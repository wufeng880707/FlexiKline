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

/// Dashed path cache.
library;

import 'dart:ui';

import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('cachedDashPath', () {
    test('reuses dashed path for the same source path and dashes', () {
      final path = _linePath();

      final first = cachedDashPath(path, dashes: const [3, 3]);
      final second = cachedDashPath(path, dashes: const [3, 3]);

      expect(identical(first, second), isTrue);
    });

    test('does not reuse cache across different source paths', () {
      final first = cachedDashPath(_linePath(), dashes: const [3, 3]);
      final second = cachedDashPath(_linePath(), dashes: const [3, 3]);

      expect(identical(first, second), isFalse);
    });

    test('does not reuse cache after dash values change', () {
      final path = _linePath();
      final dashes = <double>[3, 3];

      final first = cachedDashPath(path, dashes: dashes);
      dashes[0] = 4;
      final second = cachedDashPath(path, dashes: dashes);

      expect(identical(first, second), isFalse);
    });
  });
}

Path _linePath() {
  return Path()
    ..moveTo(0, 0)
    ..lineTo(100, 0);
}
