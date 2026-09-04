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

import 'package:flutter/painting.dart';

void drawBusinessOverlayDashedLine(
  Canvas canvas, {
  required double startX,
  required double endX,
  required double dy,
  required Color color,
  required double width,
  required double dashWidth,
  required double dashSpace,
}) {
  final path = Path();
  double dx = startX;
  bool draw = true;
  while (dx < endX) {
    if (draw) {
      path.moveTo(dx, dy);
      path.lineTo((dx + dashWidth).clamp(startX, endX), dy);
    }
    dx += draw ? dashWidth : dashSpace;
    draw = !draw;
  }
  canvas.drawPath(
    path,
    Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke,
  );
}

void drawBusinessOverlayDragHandle(
  Canvas canvas, {
  required Offset center,
  required Color color,
  required double size,
}) {
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: size, height: size),
      const Radius.circular(3),
    ),
    Paint()
      ..color = color
      ..style = PaintingStyle.fill,
  );

  final linePaint = Paint()
    ..color = const Color(0xFFFFFFFF)
    ..strokeWidth = 1.2
    ..style = PaintingStyle.stroke;

  for (int i = -1; i <= 1; i++) {
    final y = center.dy + i * 3.5;
    canvas.drawLine(Offset(center.dx - 4, y), Offset(center.dx + 4, y), linePaint);
  }
}

void drawBusinessOverlayCloseButton(
  Canvas canvas, {
  required Rect rect,
  required Color fillColor,
  required Color iconColor,
}) {
  final center = rect.center;
  canvas.drawRRect(
    RRect.fromRectAndRadius(rect, const Radius.circular(3)),
    Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill,
  );

  final xPaint = Paint()
    ..color = iconColor
    ..strokeWidth = 1.5
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round;
  const d = 4.0;
  canvas.drawLine(Offset(center.dx - d, center.dy - d), Offset(center.dx + d, center.dy + d), xPaint);
  canvas.drawLine(Offset(center.dx + d, center.dy - d), Offset(center.dx - d, center.dy + d), xPaint);
}

Rect businessOverlayRightButtonRect(
  Rect chartRect, {
  required double dy,
  required double size,
  double trailing = 8,
}) {
  final right = chartRect.right - trailing;
  return Rect.fromCenter(
    center: Offset(right - size / 2, dy),
    width: size,
    height: size,
  );
}
