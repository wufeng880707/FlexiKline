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

part of 'ema.dart';

@CopyWith()
class EMAIndicator extends ComputedIndicator {
  EMAIndicator({
    super.zIndex = 0,
    required super.height,
    super.padding = defaultMainIndicatorPadding,
    this.calcParam = const EmaParam(),
    required this.tipsPadding,
  }) : super(key: const ComputedIndicatorKey('ema'));

  /// EMA 参数（包含所有配置）
  @override
  final EmaParam calcParam;

  /// Tips 相关参数（仅用于显示）
  final EdgeInsets tipsPadding;

  @override
  ComputedPaintObject<EMAIndicator> createPaintObject() {
    return EMAPaintObject();
  }

  @override
  IndicatorCalculator createCalculator(int dataIndex) => _EMACalculator(this, dataIndex);
}

class _EMACalculator extends ComputedIndicatorCalculator<EMAIndicator> with EmaDataMixin<EMAIndicator> {
  _EMACalculator(super.indicator, super.dataIndex);
}

class EMAPaintObject<T extends EMAIndicator> extends ComputedPaintObject<T>
    with EmaDataMixin<T>, MultiPeriodLinePainter<T, EMALineConfig> {
  EMAPaintObject();

  @override
  Iterable<EMALineConfig> get lineConfigs => indicator.calcParam.enabledLines;

  @override
  int periodOf(EMALineConfig line) => line.period;

  @override
  Color colorOf(EMALineConfig line) => line.color;

  @override
  double widthOf(EMALineConfig line) => line.width;

  @override
  double get pointRadius => indicator.calcParam.display.pointRadius;

  @override
  double? valueOf(FlexiCandleModel model, int lineIndex) => model.getEmaList(dataIndex)?.getItem(lineIndex);

  @override
  MinMax? computeVisibleMinMax(int start, int end) {
    if (!klineData.canPaintChart) return null;
    return calcuEmaMinmax(
      indicator.calcParam,
      start: start,
      end: end,
    );
  }

  @override
  void paint(Canvas canvas, Size size, {required int start, required int end}) {
    paintEMALine(canvas, size);
  }

  /// 绘制EMA线
  void paintEMALine(Canvas canvas, Size size) {
    paintMultiPeriodLines(canvas);
  }

  @override
  Size? paintTips(
    Canvas canvas, {
    FlexiCandleModel? model,
    Offset? offset,
    Rect? tipsRect,
  }) {
    model ??= offsetToCandle(offset);
    if (model == null || !model.isValidEmaList(dataIndex)) return null;

    final children = <TextSpan>[];
    final enabledLines = indicator.calcParam.enabledLines;
    final emaList = model.getEmaList(dataIndex)!;

    for (int i = 0; i < enabledLines.length && i < emaList.length; i++) {
      final lineConfig = enabledLines[i];
      if (lineConfig.period <= 0) continue; // 跳过无效周期

      final val = emaList.getItem(i);
      if (val == null) continue;

      // 📊 根据配置决定显示内容
      final displayPeriod = indicator.calcParam.display.showPeriodInTips;
      final prefix = displayPeriod ? 'EMA${lineConfig.period}:' : 'EMA:';

      final text = formatNumber(
        val.d,
        precision: indicator.calcParam.display.precision,
        cutInvalidZero: true,
        prefix: prefix,
        suffix: '  ',
      );
      children.add(
        TextSpan(
          text: text,
          style: TextStyle(color: lineConfig.color),
        ),
      );
    }

    // 📋 如果没有任何内容要显示，返回null
    if (children.isEmpty) return null;

    tipsRect ??= drawableRect;
    return canvas.drawText(
      offset: tipsRect.topLeft,
      textSpan: TextSpan(children: children),
      drawDirection: DrawDirection.ltr,
      drawableRect: tipsRect,
      textAlign: TextAlign.left,
      padding: indicator.tipsPadding,
      maxLines: 1,
    );
  }

  @override
  void paintCross(Canvas canvas, Offset offset, {FlexiCandleModel? model}) {
    // EMA不需要特殊十字线处理，可留空
  }
}
