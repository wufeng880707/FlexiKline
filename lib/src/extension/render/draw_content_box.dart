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

import 'dart:math' as math;

import 'package:flutter/painting.dart';

import 'types.dart';

Offset resolveContentBoxOffset({
  required Offset offset,
  required Size containerSize,
  required DrawDirection drawDirection,
  required Rect? drawableRect,
}) {
  if (drawableRect == null) {
    return switch (drawDirection) {
      DrawDirection.rtl => Offset(offset.dx - containerSize.width, offset.dy),
      DrawDirection.center => Offset(offset.dx - containerSize.width / 2, offset.dy),
      DrawDirection.ltr => offset,
    };
  }

  final dy = math.max(
    drawableRect.top,
    math.min(offset.dy, drawableRect.bottom),
  );
  final dx = switch (drawDirection) {
    DrawDirection.ltr => math.max(
        drawableRect.left,
        math.min(offset.dx, drawableRect.right - containerSize.width),
      ),
    DrawDirection.center => math.max(
        drawableRect.left,
        math.min(offset.dx, drawableRect.right - containerSize.width / 2),
      ),
    DrawDirection.rtl => math.max(
        drawableRect.left,
        math.min(
          drawableRect.right - containerSize.width,
          offset.dx - containerSize.width,
        ),
      ),
  };

  return Offset(dx, dy);
}

void drawContentBoxDecoration(
  Canvas canvas,
  Rect rect, {
  required Color? backgroundColor,
  required BorderRadius? borderRadius,
  required BorderSide? borderSide,
}) {
  final isDrawBg = backgroundColor != null && backgroundColor.a != 0;
  final isDrawBorder = borderSide != null && borderSide.color.a != 0 && borderSide.width > 0;
  if (!isDrawBg && !isDrawBorder) return;

  final path = Path();
  if (borderRadius != null) {
    path.addRRect(RRect.fromLTRBAndCorners(
      rect.left,
      rect.top,
      rect.right,
      rect.bottom,
      topLeft: borderRadius.topLeft,
      topRight: borderRadius.topRight,
      bottomLeft: borderRadius.bottomLeft,
      bottomRight: borderRadius.bottomRight,
    ));
  } else {
    path.addRRect(RRect.fromLTRBR(
      rect.left,
      rect.top,
      rect.right,
      rect.bottom,
      const Radius.circular(0),
    ));
  }

  if (isDrawBg) {
    canvas.drawPath(
      path,
      Paint()
        ..color = backgroundColor
        ..style = PaintingStyle.fill
        ..strokeWidth = 1,
    );
  }

  if (isDrawBorder) {
    canvas.drawPath(
      path,
      Paint()
        ..color = borderSide.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderSide.width,
    );
  }
}
