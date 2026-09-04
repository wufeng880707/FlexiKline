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

import 'dart:ui';

import '../../framework/export.dart';
import '../../model/export.dart';

mixin MultiPeriodLinePainter<T extends ComputedIndicator, L> on ComputedPaintObject<T> {
  Iterable<L> get lineConfigs;

  int periodOf(L line);

  Color colorOf(L line);

  double widthOf(L line);

  double get pointRadius;

  FlexiNum? valueOf(FlexiCandleModel model, int lineIndex);

  void paintMultiPeriodLines(Canvas canvas) {
    if (!klineData.canPaintChart) return;

    final lines = lineConfigs.toList(growable: false);
    if (lines.isEmpty) return;

    final list = klineData.list;
    final start = klineData.start;
    final end = (klineData.end + 1).clamp(start, list.length);
    final offset = startCandleDx - candleWidthHalf;

    for (int j = 0; j < lines.length; j++) {
      final line = lines[j];
      if (periodOf(line) <= 0) continue;

      final points = <Offset>[];
      for (int i = start; i < end; i++) {
        final val = valueOf(list[i], j);
        if (val == null) continue;

        final point = Offset(
          offset - (i - start) * candleActualWidth,
          valueToDy(val, correct: false),
        );
        points.add(point);

        final radius = pointRadius;
        if (radius > 0) {
          canvas.drawCircle(
            point,
            radius,
            Paint()
              ..color = colorOf(line)
              ..style = PaintingStyle.fill,
          );
        }
      }

      if (points.isNotEmpty) {
        canvas.drawPath(
          Path()..addPolygon(points, false),
          Paint()
            ..color = colorOf(line)
            ..style = PaintingStyle.stroke
            ..strokeWidth = widthOf(line),
        );
      }
    }
  }
}
