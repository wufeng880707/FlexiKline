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

import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constant.dart';
import '../extension/basic_type_ext.dart';
import '../extension/functions_ext.dart';
import '../extension/geometry_ext.dart';
import '../framework/chart/indicator.dart';
import '../framework/configuration.dart';
import '../framework/logger.dart';
import '../indicators/candle/candle.dart';
import '../indicators/time/time.dart';
import '../kline_controller.dart';
import '../model/layout_mode.dart';
import '../utils/platform_util.dart';
import 'non_touch_gesture_detector.dart';
import 'touch_gesture_detector.dart';

typedef MagnifierDecorationShapeBuilder = ShapeBorder Function(
  BuildContext context,
  BorderSide side,
);

class FlexiKlineWidget extends StatefulWidget {
  const FlexiKlineWidget({
    super.key,
    required this.controller,
    this.candle,
    this.time,
    this.mainIndicators,
    this.subIndicators,
    this.alignment,
    this.decoration,
    this.foregroundDecoration,
    this.mainForegroundViewBuilder,
    this.mainBackgroundView,
    this.isTouchDevice,
    this.onDoubleTap,
    this.drawToolbar,
    this.drawToolbarInitHeight = 50,
    this.keepDrawToolbarFullyVisible = true,
    this.magnifierDecorationShapeBuilder,
    this.exitZoomButtonBuilder,
    this.exitZoomButtonAlignment = AlignmentDirectional.bottomEnd,
    this.exitZoomButtonPadding = const EdgeInsetsDirectional.all(12),
  });

  FlexiKlineWidget.indicator({
    super.key,
    required this.controller,
    required IIndicatorConfig indicatorConfig,
    this.alignment,
    this.decoration,
    this.foregroundDecoration,
    this.mainForegroundViewBuilder,
    this.mainBackgroundView,
    this.isTouchDevice,
    this.onDoubleTap,
    this.drawToolbar,
    this.drawToolbarInitHeight = 50,
    this.keepDrawToolbarFullyVisible = true,
    this.magnifierDecorationShapeBuilder,
    this.exitZoomButtonBuilder,
    this.exitZoomButtonAlignment = AlignmentDirectional.bottomEnd,
    this.exitZoomButtonPadding = const EdgeInsetsDirectional.all(12),
  })  : candle = indicatorConfig.candle,
        time = indicatorConfig.time,
        mainIndicators = indicatorConfig.mainIndicators,
        subIndicators = indicatorConfig.subIndicators;

  final FlexiKlineController controller;

  /// 蜡烛图指标
  final CandleBaseIndicator? candle;

  /// 时间轴指标
  final TimeBaseIndicator? time;

  /// 主区可选指标列表
  final List<Indicator>? mainIndicators;

  /// 副区可选指标列表
  final List<Indicator>? subIndicators;

  /// Container属性配置
  final AlignmentGeometry? alignment;
  final BoxDecoration? decoration;
  final Decoration? foregroundDecoration;

  /// 主区前台View构造器
  /// 用于扩展定制Loading/自定义按钮等
  final WidgetBuilder? mainForegroundViewBuilder;

  /// 主区后台View
  /// 用于扩展展示Logo/watermark等静态View
  final Widget? mainBackgroundView;

  /// 整个图表双击事件
  final GestureTapCallback? onDoubleTap;

  /// 绘制工具条仅在绘制完成或选中某个DrawOverlay时展示.
  final Widget? drawToolbar;

  /// 用于计算[drawToolbar]初始展示的位置向对于canvas底部的位置.
  final double drawToolbarInitHeight;

  /// 是否保持[drawToolbar]完全可见.
  final bool keepDrawToolbarFullyVisible;

  /// 是否是触摸设备.
  final bool? isTouchDevice;

  /// 绘制点指针放大镜DecorationShape.
  final MagnifierDecorationShapeBuilder? magnifierDecorationShapeBuilder;

  /// 自定义退出指标缩放按钮
  final WidgetBuilder? exitZoomButtonBuilder;

  /// 退出指标缩放按钮Alignment
  final AlignmentGeometry exitZoomButtonAlignment;

  /// 缩放按钮Padding
  final EdgeInsetsGeometry exitZoomButtonPadding;

  @override
  State<FlexiKlineWidget> createState() => _FlexiKlineWidgetState();
}

class _FlexiKlineWidgetState extends State<FlexiKlineWidget> with WidgetsBindingObserver, FlexiLog {
  @override
  String get logTag => 'FlexiKlineWidget';

  bool get isTouchDevice => widget.isTouchDevice ?? PlatformUtil.isTouch;

  /// 绘制工具条 Key，用于获取尺寸。
  GlobalKey? _drawToolbarKey;
  GlobalKey get drawToolbarKey => _drawToolbarKey ??= GlobalKey();

  /// 绘制工具条位置
  late final ValueNotifier<Offset> _drawToolbarPosition;
  Offset get drawToolbarPosition => _drawToolbarPosition.value;

  _MagnifierDecorationCacheKey? _magnifierDecorationCacheKey;
  MagnifierDecoration? _magnifierDecorationCache;

  FlexiKlineController get controller => widget.controller;

  IConfiguration get configuration => controller.configuration;

  IFlexiKlineTheme get theme => configuration.theme;

  IIndicatorConfig? get indicatorConfigOrNull {
    final config = configuration;
    if (config is IIndicatorConfig) {
      return config as IIndicatorConfig;
    }
    return null;
  }

  CandleBaseIndicator resolveCandle(FlexiKlineWidget widget) {
    return widget.candle ?? indicatorConfigOrNull?.candle ?? CandleIndicator();
  }

  TimeBaseIndicator resolveTime(FlexiKlineWidget widget) {
    return widget.time ?? indicatorConfigOrNull?.time ?? TimeIndicator();
  }

  List<Indicator> resolveMainIndicators(FlexiKlineWidget widget) {
    return widget.mainIndicators ?? indicatorConfigOrNull?.mainIndicators ?? const [];
  }

  List<Indicator> resolveSubIndicators(FlexiKlineWidget widget) {
    return widget.subIndicators ?? indicatorConfigOrNull?.subIndicators ?? const [];
  }

  @override
  void initState() {
    super.initState();

    logger = controller.logger;

    // 挂载指标并恢复已激活的 PaintObject。
    controller.mountIndicators(
      candle: resolveCandle(widget),
      time: resolveTime(widget),
      mainIndicators: resolveMainIndicators(widget),
      subIndicators: resolveSubIndicators(widget),
    );

    // 同步 controller 生命周期。
    controller.initState();

    // 处理挂载前暂存的数据。
    controller.flushPendingKlineData();

    _drawToolbarPosition = ValueNotifier(
      configuration.getDrawToolbarPosition(),
    );

    WidgetsBinding.instance.addObserver(this);
    final lifecycleState = WidgetsBinding.instance.lifecycleState;
    controller.setLastPriceCountDownActive(lifecycleState == null || lifecycleState == AppLifecycleState.resumed);
  }

  @override
  void didUpdateWidget(covariant FlexiKlineWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    logd('didUpdateWidget');

    // 父组件更换 controller 时，完成新旧 controller 的生命周期交接。
    if (oldWidget.controller != widget.controller) {
      final oldController = oldWidget.controller;
      oldController.dispose();
      logger = controller.logger;

      controller.mountIndicators(
        candle: resolveCandle(widget),
        time: resolveTime(widget),
        mainIndicators: resolveMainIndicators(widget),
        subIndicators: resolveSubIndicators(widget),
      );
      controller.initState();
      controller.flushPendingKlineData();
      return;
    }

    // 按 Widget 新旧声明增量同步指标。
    controller.updateIndicators(
      oldCandle: resolveCandle(oldWidget),
      newCandle: resolveCandle(widget),
      oldTime: resolveTime(oldWidget),
      newTime: resolveTime(widget),
      oldMainIndicators: resolveMainIndicators(oldWidget),
      newMainIndicators: resolveMainIndicators(widget),
      oldSubIndicators: resolveSubIndicators(oldWidget),
      newSubIndicators: resolveSubIndicators(widget),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    logd('didChangeDependencies');
  }

  @override
  void didHaveMemoryPressure() {
    controller.evictInactiveKlineDataCache();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    controller.setLastPriceCountDownActive(state == AppLifecycleState.resumed);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    configuration.saveDrawToolbarPosition(drawToolbarPosition);
    _drawToolbarPosition.dispose();
    _drawToolbarKey = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final biggest = constraints.biggest;
        return ValueListenableBuilder<FlexiLayoutMode>(
          valueListenable: controller.layoutModeListenable,
          child: _buildKlineContainer(context),
          builder: (context, layoutMode, child) {
            if (layoutMode == FlexiLayoutMode.adapt) {
              // adapt 只消费父约束宽度。
              if (biggest.width.isFinite) {
                controller.setAdaptLayoutMode(width: biggest.width);
              }
            } else if (layoutMode == FlexiLayoutMode.fixed) {
              // fixed 每个维度独立决策：biggest 优先，fixedSize 补位。
              final userSize = controller.fixedSize;
              final w = biggest.width.isFinite ? biggest.width : userSize?.width;
              final h = biggest.height.isFinite ? biggest.height : userSize?.height;

              if (w != null && w.isFinite && h != null && h.isFinite) {
                controller.setFixedLayoutMode(Size(w, h));
              } else {
                logw(
                  'FlexiLayoutMode.fixed: cannot resolve finite canvas size. '
                  'biggest=$biggest, fixedSize=$userSize',
                );
                assert(
                  false,
                  'FlexiLayoutMode.fixed requires a finite canvas size. '
                  'Use a bounded parent, pass initialFixedSize, or call '
                  'setFixedLayoutMode(size) before first fixed render in scrollable parents.',
                );
              }
            }
            return child!;
          },
        );
      },
    );
  }

  Widget _buildKlineContainer(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller.canvasRectListenable,
      builder: (context, canvasRect, child) {
        if (controller.drawState.isEditing) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            configuration.saveDrawToolbarPosition(
              _updateDrawToolbarPosition(drawToolbarPosition, canvasRect),
            );
          });
        }
        return _buildKlineContent(context, canvasRect);
      },
    );
  }

  Widget _buildKlineContent(BuildContext context, Rect canvasRect) {
    final canvasSize = canvasRect.size;
    final mainRect = controller.mainRect;
    return Container(
      alignment: widget.alignment,
      width: canvasRect.width,
      height: canvasRect.height,
      decoration: widget.decoration ?? BoxDecoration(color: controller.theme.chartBg),
      foregroundDecoration: widget.foregroundDecoration,
      child: Stack(
        children: <Widget>[
          if (widget.mainBackgroundView != null)
            Positioned.fromRect(
              key: const ValueKey('MainBackground'),
              rect: mainRect,
              child: IgnorePointer(
                child: widget.mainBackgroundView!,
              ),
            ),
          RepaintBoundary(
            key: const ValueKey('GridAndChartLayer'),
            child: CustomPaint(
              size: canvasSize,
              painter: GridPainter(
                controller: controller,
              ),
              foregroundPainter: ChartPainter(
                controller: controller,
              ),
              isComplex: true,
            ),
          ),
          RepaintBoundary(
            key: const ValueKey('BusinessOverlayLayer'),
            child: CustomPaint(
              size: canvasSize,
              painter: BusinessOverlayPainter(
                controller: controller,
              ),
            ),
          ),
          RepaintBoundary(
            key: const ValueKey('DrawAndCrossLayer'),
            child: CustomPaint(
              size: canvasSize,
              painter: DrawPainter(
                controller: controller,
              ),
              foregroundPainter: CrossPainter(
                controller: controller,
              ),
              isComplex: true,
            ),
          ),
          isTouchDevice
              ? TouchGestureDetector(
                  key: const ValueKey('TouchGestureDetector'),
                  controller: controller,
                  onDoubleTap: widget.onDoubleTap,
                )
              : NonTouchGestureDetector(
                  key: const ValueKey('NonTouchGestureDetector'),
                  controller: controller,
                  onDoubleTap: widget.onDoubleTap,
                ),
          _buildMagnifier(context, canvasRect),
          _buildDrawToolbar(context, canvasRect),
          Positioned.fromRect(
            rect: mainRect,
            child: _buildMainForgroundView(context),
          ),
          Positioned.fromRect(
            rect: mainRect,
            child: _buildExitZoomButton(context, mainRect),
          ),
        ],
      ),
    );
  }

  Widget _buildMainForgroundView(BuildContext context) {
    if (widget.mainForegroundViewBuilder != null) {
      return widget.mainForegroundViewBuilder!(context);
    }

    return ValueListenableBuilder(
      valueListenable: controller.loadingStateListenable,
      builder: (context, loadingState, child) {
        final loadingConfig = controller.settingConfig.loading;
        return Offstage(
          offstage: !(loadingState.showLoading && controller.settingConfig.autoLoadMoreData),
          child: Center(
            key: const ValueKey('loadingView'),
            child: SizedBox.square(
              dimension: loadingConfig.size,
              child: CircularProgressIndicator(
                strokeWidth: loadingConfig.strokeWidth,
                backgroundColor: loadingConfig.backgroundColor ?? controller.theme.tooltipBg,
                valueColor: AlwaysStoppedAnimation<Color>(
                  loadingConfig.valueColor ?? controller.theme.textColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Offset _updateDrawToolbarPosition(Offset newPosition, [Rect? canvasRect]) {
    canvasRect ??= controller.canvasRect;
    final size = drawToolbarKey.currentContext?.size;
    if (widget.keepDrawToolbarFullyVisible && size != null && size.isFinite) {
      newPosition = Offset(
        newPosition.dx.clamp(
          canvasRect.left,
          math.max(canvasRect.left, canvasRect.right - size.width),
        ),
        newPosition.dy.clamp(
          canvasRect.top,
          math.max(canvasRect.top, canvasRect.bottom - size.height),
        ),
      );
    } else {
      newPosition = newPosition.clamp(canvasRect);
    }
    return _drawToolbarPosition.value = newPosition;
  }

  /// 绘制工具条。
  Widget _buildDrawToolbar(BuildContext flexiKlineContext, Rect canvasRect) {
    if (widget.drawToolbar == null) return const SizedBox.shrink();
    final drawToolbarWrapper = SizedBox(
      key: drawToolbarKey,
      child: widget.drawToolbar!,
    );
    return ValueListenableBuilder(
      valueListenable: controller.drawStateListenable,
      builder: (context, state, child) => Visibility(
        visible: state.isEditing,
        child: ValueListenableBuilder(
          valueListenable: _drawToolbarPosition,
          builder: (context, position, child) {
            if (position == Offset.infinite || !canvasRect.contains(position)) {
              // 无效位置重置到画布左下角。
              position = Offset(0, canvasRect.height - widget.drawToolbarInitHeight);
            }
            return Positioned(
              left: position.dx,
              top: position.dy,
              child: MouseRegion(
                cursor: SystemMouseCursors.move,
                child: Draggable(
                  key: const ValueKey('DrawToolbarDraggable'),
                  feedback: drawToolbarWrapper,
                  childWhenDragging: const SizedBox.shrink(),
                  child: drawToolbarWrapper,
                  onDragEnd: (details) {
                    final box = flexiKlineContext.findRenderObject() as RenderBox;
                    final newPosition = box.globalToLocal(details.offset);
                    configuration.saveDrawToolbarPosition(
                      _updateDrawToolbarPosition(newPosition, canvasRect),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// 业务叠加层工具条
  /// 放大镜
  Widget _buildMagnifier(BuildContext context, Rect drawRect) {
    final config = controller.drawConfig.magnifier;
    if (!config.enable || config.size.isEmpty) {
      return const SizedBox.shrink();
    }

    return ValueListenableBuilder(
      valueListenable: controller.drawPointerListenable,
      builder: (context, pointer, child) {
        final pointerOffset = pointer?.offset;
        final mainRect = controller.mainRect;
        final bool visible = pointerOffset != null && pointerOffset.isFinite && mainRect.include(pointerOffset);

        double left = config.margin.left;
        double top = config.margin.top;
        Offset focalPosition = Offset.zero;

        if (visible) {
          top = mainRect.top + config.margin.top;
          if (pointerOffset.dx > mainRect.center.dx) {
            left = mainRect.left + config.margin.left;
          } else {
            final valueTxtWidth = controller.drawState.object?.valueTicksSize?.width ?? 0;
            left = mainRect.right - config.margin.right - config.size.width - valueTxtWidth;
          }
          left = left.clamp(
            drawRect.left,
            math.max(drawRect.left, drawRect.right - config.size.width),
          );
          top = top.clamp(
            drawRect.top,
            math.max(drawRect.top, drawRect.bottom - config.size.height),
          );
          final magnifierCenter = Offset(
            left + config.size.width / 2,
            top + config.size.height / 2,
          );
          focalPosition = pointerOffset - magnifierCenter;
        }

        final theme = controller.theme;
        final magnifierColor = controller.drawState.object?.line.paint.color ?? theme.drawToolColor;
        final magnifierSide = config.shapeSide.copyWith(
          color: config.shapeSide.color == transparent ? theme.gridLineColor : config.shapeSide.color,
        );
        final magnifierDecoration = _resolveMagnifierDecoration(
          context,
          opacity: config.decorationOpacity,
          shadows: config.decorationShadows,
          magnifierColor: magnifierColor,
          side: magnifierSide,
        );

        return Positioned(
          key: const ValueKey('MagnifierPositioned'),
          left: left,
          top: top,
          child: Visibility(
            key: const ValueKey('MagnifierVisibility'),
            visible: visible,
            child: RawMagnifier(
              key: const ValueKey('KlineRawMagnifier'),
              clipBehavior: config.clipBehavior == Clip.none ? Clip.hardEdge : config.clipBehavior,
              decoration: magnifierDecoration,
              size: config.size,
              focalPointOffset: focalPosition,
              magnificationScale: config.magnificationScale,
            ),
          ),
        );
      },
    );
  }

  MagnifierDecoration _resolveMagnifierDecoration(
    BuildContext context, {
    required double opacity,
    required List<BoxShadow>? shadows,
    required Color magnifierColor,
    required BorderSide side,
  }) {
    final key = _MagnifierDecorationCacheKey(
      opacity: opacity,
      shadows: shadows,
      magnifierColor: magnifierColor,
      side: side,
      shapeBuilder: widget.magnifierDecorationShapeBuilder,
    );
    final cached = _magnifierDecorationCache;
    if (cached != null && key == _magnifierDecorationCacheKey) {
      return cached;
    }

    final decoration = MagnifierDecoration(
      opacity: opacity,
      shadows: shadows ??
          [
            BoxShadow(
              offset: const Offset(0.1, 0.1),
              blurRadius: 2,
              spreadRadius: 3,
              color: magnifierColor.withAlpha(0.2.alpha),
            ),
          ],
      shape: widget.magnifierDecorationShapeBuilder?.call(context, side) ?? CircleBorder(side: side),
    );
    _magnifierDecorationCacheKey = key;
    return _magnifierDecorationCache = decoration;
  }

  /// 退出Zoom缩放按钮
  Widget _buildExitZoomButton(BuildContext context, Rect mainRect) {
    return ValueListenableBuilder(
      valueListenable: controller.isChartZoomingListenable,
      builder: (context, isStartZomming, child) => Visibility(
        visible: isStartZomming,
        child: Container(
          alignment: widget.exitZoomButtonAlignment,
          padding: widget.exitZoomButtonPadding,
          child: widget.exitZoomButtonBuilder?.call(context) ??
              IconButton(
                onPressed: controller.exitChartZoom.debounce(),
                constraints: const BoxConstraints(),
                style: IconButton.styleFrom(
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  fixedSize: const Size(20, 20),
                  foregroundColor: theme.tooltipTextColor,
                  backgroundColor: theme.tooltipBg.withAlpha(0.8.alpha),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  side: BorderSide(color: theme.gridLineColor, width: 1),
                ),
                icon: const Text('A', style: TextStyle(fontSize: 12)),
              ),
        ),
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  GridPainter({
    required this.controller,
  }) : super(repaint: controller.repaintGridBg);

  final FlexiKlineController controller;

  @override
  void paint(Canvas canvas, Size size) {
    controller.paintGrid(canvas, size);
  }

  @override
  bool shouldRepaint(covariant GridPainter oldDelegate) => oldDelegate.controller != controller;
}

class ChartPainter extends CustomPainter {
  ChartPainter({
    required this.controller,
  }) : super(repaint: controller.repaintChart);

  final FlexiKlineController controller;

  @override
  void paint(Canvas canvas, Size size) {
    Timeline.startSync('Flexi-PaintChart');

    // try {
    //   /// 保存画布状态
    //   canvas.save();
    //   canvas.clipRect(controller.canvasRect);
    controller.paintChart(canvas, size);
    // } finally {
    //   /// 恢复画布状态
    //   canvas.restore();
    // }

    Timeline.finishSync();
  }

  @override
  bool shouldRepaint(covariant ChartPainter oldDelegate) => oldDelegate.controller != controller;
}

class BusinessOverlayPainter extends CustomPainter {
  BusinessOverlayPainter({
    required this.controller,
  }) : super(
          repaint: Listenable.merge([
            controller.repaintBusinessOverlay,
            controller.repaintBusinessOverlayGeometry,
          ]),
        );

  final FlexiKlineController controller;

  @override
  void paint(Canvas canvas, Size size) {
    controller.paintBusinessOverlay(canvas, size);
  }

  @override
  bool shouldRepaint(covariant BusinessOverlayPainter oldDelegate) => oldDelegate.controller != controller;
}

class DrawPainter extends CustomPainter {
  DrawPainter({
    required this.controller,
  }) : super(repaint: controller.repaintDraw);

  final FlexiKlineController controller;

  @override
  void paint(Canvas canvas, Size size) {
    if (!controller.isDrawVisible) return;

    try {
      canvas.save();
      canvas.clipRect(controller.mainRect);

      controller.paintDraw(canvas, size);
    } finally {
      canvas.restore();
    }

    controller.drawStateAxisTicksText(canvas, size);
  }

  @override
  bool shouldRepaint(covariant DrawPainter oldDelegate) => oldDelegate.controller != controller;
}

class CrossPainter extends CustomPainter {
  CrossPainter({
    required this.controller,
  }) : super(repaint: controller.repaintCross);

  final FlexiKlineController controller;

  @override
  void paint(Canvas canvas, Size size) {
    try {
      canvas.save();
      canvas.clipRect(controller.canvasRect);

      controller.paintCross(canvas, size);
    } finally {
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CrossPainter oldDelegate) => oldDelegate.controller != controller;
}

final class _MagnifierDecorationCacheKey {
  const _MagnifierDecorationCacheKey({
    required this.opacity,
    required this.shadows,
    required this.magnifierColor,
    required this.side,
    required this.shapeBuilder,
  });

  final double opacity;
  final List<BoxShadow>? shadows;
  final Color magnifierColor;
  final BorderSide side;
  final MagnifierDecorationShapeBuilder? shapeBuilder;

  @override
  bool operator ==(Object other) =>
      other is _MagnifierDecorationCacheKey &&
      other.opacity == opacity &&
      identical(other.shadows, shadows) &&
      other.magnifierColor == magnifierColor &&
      other.side == side &&
      identical(other.shapeBuilder, shapeBuilder);

  @override
  int get hashCode => Object.hash(
        opacity,
        identityHashCode(shadows),
        magnifierColor,
        side,
        identityHashCode(shapeBuilder),
      );
}
