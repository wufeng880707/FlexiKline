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

/// 回归测试：平移结束后 Y 轴平滑区间逐帧收敛，并最终归位到精确值。
///
/// 覆盖层级：controller 的 `onChartMove` / `onChartPanEnd` / `paintChart`。
/// 不覆盖：手势识别、GestureDetector 派发——那些只能靠 widget 测试或真机验证。
///
/// 核心不变量：`onChartPanEnd()` 不在第一帧跳到精确值，辅助线随区间一起刷新；
/// 收敛完成后 minMax 回到精确值。
///
/// smooth 的可观测差异需要至少两帧连续 smoothFactor < 1.0 且可见范围在帧间变化：
/// 首帧 smooth 无旧缓存，`_smoothMinMax` 从 `_minMax` 起插值结果等于精确值；
/// 第二帧 smooth 从上一帧的 `_smoothMinMax` 向新 `_minMax` 插值，才能产生滞后。
@TestOn('vm')
library;

import 'dart:math' as math;

import 'package:flexi_formatter/date_time.dart' show TimeUnit;
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flexi_kline/src/draw_objects/trend_angle.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/support.dart';

const _spec = KlineSpec(symbol: 'SMOOTH-TEST', interval: FlexiTimeInterval(1, TimeUnit.day));
const _angleType = FlexiDrawType('trendAngle', 2);

/// 阶梯蜡烛：第 i 根（0 为最旧）的中心价格 = base + i * step。
List<CandleModel> _stairCandles({
  int count = 200,
  double base = 100,
  double step = 10,
  double spread = 5,
  int latestTimestamp = 12000000,
  int intervalMs = 60000,
}) => genCandleList(
  count: count,
  latestTimestamp: latestTimestamp,
  intervalMs: intervalMs,
  ohlc: (index) {
    final center = base + index * step;
    return (open: center - spread / 2, high: center + spread, low: center - spread, close: center + spread / 2);
  },
);

/// 当前生效区间的上端：主图区顶边对应的价格。
double _rangeMax(FlexiKlineController chart) {
  return chart.dyToCandleValue(chart.mainChartRect.top)!.toDouble();
}

void main() {
  group('v2.5.0/panSmoothFactor/归位', () {
    late FlexiKlineController chart;

    Future<void> arrange(WidgetTester tester, {List<CandleModel>? candles}) async {
      final scene = ControllerScenario();
      addTearDown(scene.dispose);
      await scene.initWithData(
        _spec,
        candles ?? _stairCandles(count: 200),
        canvasWidth: 400,
        candle: TestCandleIndicator(visibleMinMaxFromData: true),
      );
      chart = scene.controller;
      chart.flushPendingKlineData();
      await paintChartFrame(tester, chart);
    }

    /// 连续两帧 smoothFactor=0.15 平移，使 _smoothMinMax 产生可观测的滞后。
    /// 返回第二帧的 rangeMax（插值态）。
    Future<double> enterSmoothState(WidgetTester tester) async {
      // 帧 1：大幅平移, factor=0.15 → 首帧无旧缓存，值等于精确值，但建立了 _smoothMinMax
      chart.onChartMove(const Offset(100, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);

      // 帧 2：继续大幅平移, factor=0.15 → _smoothMinMax 从帧 1 的旧值向新目标插值，产生滞后
      chart.onChartMove(const Offset(100, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);

      return _rangeMax(chart);
    }

    Future<List<double>> settlePanRange(WidgetTester tester) async {
      final values = <double>[];
      for (var i = 0; i < 64; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        await paintChartFrame(tester, chart);
        values.add(_rangeMax(chart));
      }
      return values;
    }

    testWidgets('onChartPanEnd 后 Y 轴区间逐帧收敛，最后一帧没有明显跳动', (tester) async {
      await arrange(tester);
      final smoothedMax = await enterSmoothState(tester);

      chart.onChartPanEnd();
      await paintChartFrame(tester, chart);
      final firstStep = _rangeMax(chart);
      final values = await settlePanRange(tester);
      final preciseMax = values.last;

      await paintChartFrame(tester, chart);
      expect(_rangeMax(chart), preciseMax, reason: '归位后连续帧不变');
      expect(smoothedMax, isNot(closeTo(preciseMax, 0.01)), reason: 'smooth 态与精确态的 rangeMax 应有可观测差异');
      expect(firstStep, isNot(closeTo(preciseMax, 0.01)), reason: '收尾首帧不应跳到精确区间');
      expect((values.last - values[values.length - 2]).abs(), lessThan((smoothedMax - preciseMax).abs() * 0.01));
    });

    testWidgets('惯性结束重算 Y 轴时同步通知辅助线绘制层', (tester) async {
      await arrange(tester);
      registerTestDrawObject(chart);
      chart.setDrawVisible(true);
      final center = chart.mainRect.center;
      drawTestLine(chart, from: center, to: center.translate(40, -20));
      expect(chart.shouldPaintDraw, isTrue);

      await enterSmoothState(tester);
      var drawRepaints = 0;
      chart.repaintDraw.addListener(() => drawRepaints++);

      chart.onChartPanEnd();
      expect(drawRepaints, 1, reason: 'Y 轴区间归位时辅助线必须在同一帧重算屏幕坐标');
      await settlePanRange(tester);
    });

    testWidgets('角度线的端点和角度在惯性结束时逐帧收敛，存储的点不变', (tester) async {
      // 非线性价格分布会改变可见区间的跨度，屏幕上的角度确实会随 Y 轴自动缩放。
      final candles = genCandleList(
        count: 200,
        ohlc: (index) {
          final center = 100 + index * index * 0.1;
          return (open: center - 2.5, high: center + 5, low: center - 5, close: center + 2.5);
        },
      );
      await arrange(tester, candles: candles);
      chart.updateDrawConfig((config) => config.copyWith(enable: true));
      chart.registerDrawObjectBuilder(_angleType, (overlay, config) => TrendAngleDrawObject(overlay, config));
      chart.setDrawVisible(true);
      final center = chart.mainRect.center;
      drawTestLine(
        chart,
        from: center.translate(-40, -35),
        to: center.translate(40, 35),
        type: _angleType,
      );
      final object = chart.drawState.object!;
      final beforePoints = [for (final point in object.points) (point!.ts, point.value)];

      double displayedAngle() {
        expect(object.initPoints(chart), isTrue);
        final vector = object.points.last!.offset - object.points.first!.offset;
        return -math.atan2(vector.dy, vector.dx) * 180 / math.pi;
      }

      await enterSmoothState(tester);
      final beforeEnd = displayedAngle();
      chart.onChartPanEnd();
      await paintChartFrame(tester, chart);
      final firstStep = displayedAngle();
      final angles = <double>[];
      for (var i = 0; i < 64; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        await paintChartFrame(tester, chart);
        angles.add(displayedAngle());
      }
      final preciseAngle = angles.last;
      expect(beforeEnd, isNot(closeTo(preciseAngle, 0.001)), reason: '前置条件：平移确实改变了屏幕角度');
      expect(firstStep, isNot(closeTo(preciseAngle, 0.001)), reason: '首帧不能突然跳到最终角度');
      expect((angles.last - angles[angles.length - 2]).abs(), lessThan((beforeEnd - preciseAngle).abs() * 0.01));
      expect([for (final point in object.points) (point!.ts, point.value)], beforePoints);
    });

    testWidgets('惯性平移时取消选中角度线，不把旧屏幕坐标写回锚点', (tester) async {
      await arrange(tester);
      chart.updateDrawConfig((config) => config.copyWith(enable: true));
      chart.registerDrawObjectBuilder(_angleType, (overlay, config) => TrendAngleDrawObject(overlay, config));
      chart.setDrawVisible(true);
      final center = chart.mainRect.center;
      drawTestLine(chart, from: center.translate(-40, -35), to: center.translate(40, 35), type: _angleType);
      final object = chart.drawState.object!;
      expect(object.initPoints(chart), isTrue);
      final anchors = [for (final point in object.points) (point!.ts, point.value)];

      // Chart 先前进，Draw 仍保留上一帧的 offset：真实手势中两层绘制时机可能错开。
      chart.onChartMove(const Offset(100, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);
      chart.onChartMove(const Offset(100, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);
      chart.onDrawConfirm(center);

      expect(chart.drawState.isPrepared, isTrue);
      expect([for (final point in object.points) (point!.ts, point.value)], anchors);
    });

    testWidgets('惯性平移时切换选中对象，不改写原角度线端点', (tester) async {
      await arrange(tester);
      chart.updateDrawConfig((config) => config.copyWith(enable: true));
      chart.registerDrawObjectBuilder(_angleType, (overlay, config) => TrendAngleDrawObject(overlay, config));
      registerTestDrawObject(chart);
      chart.setDrawVisible(true);
      final center = chart.mainRect.center;
      drawTestLine(chart, from: center.translate(-40, -35), to: center.translate(40, 35), type: _angleType);
      final angleLine = chart.drawState.object!;
      drawTestLine(chart, from: center.translate(-30, -20), to: center.translate(30, 20));
      final otherLine = chart.drawState.object!;
      chart.onDrawSelect(angleLine);
      expect(angleLine.initPoints(chart), isTrue);
      final anchors = [for (final point in angleLine.points) (point!.ts, point.value)];

      // 切换到另一条已创建的辅助线时，原角度线的锚点仍应原封不动。
      chart.onChartMove(const Offset(100, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);
      chart.onChartMove(const Offset(100, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);
      chart.onDrawSelect(otherLine);

      expect(chart.drawState.object, same(otherLine));
      expect([for (final point in angleLine.points) (point!.ts, point.value)], anchors);
    });

    testWidgets('新平移打断上一轮价格区间收敛', (tester) async {
      await arrange(tester);
      await enterSmoothState(tester);
      chart.onChartPanEnd();
      await paintChartFrame(tester, chart);

      var repaints = 0;
      chart.repaintChart.addListener(() => repaints++);
      chart.onChartMove(const Offset(30, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);
      final afterNewPan = repaints;

      await tester.pump(const Duration(milliseconds: 320));
      expect(repaints, afterNewPan, reason: '旧定时器不得在新拖动时继续刷新或覆盖平滑因子');
    });

    testWidgets('不调 onChartPanEnd 则继续平移仍走插值', (tester) async {
      await arrange(tester);
      final smoothedMax1 = await enterSmoothState(tester);

      // 不调 onChartPanEnd，第三帧继续平移 factor=0.15
      chart.onChartMove(const Offset(30, 0), smoothFactor: 0.15);
      await paintChartFrame(tester, chart);
      final smoothedMax2 = _rangeMax(chart);

      chart.onChartPanEnd();
      final preciseMax = (await settlePanRange(tester)).last;

      // 反向断言：归位前至少有一帧与精确值不同
      expect(smoothedMax1 != preciseMax || smoothedMax2 != preciseMax, isTrue, reason: 'smoothFactor<1 期间至少有一帧与精确态不同');
    });

    testWidgets('连续多帧中断归位：模拟惯性动画打断', (tester) async {
      await arrange(tester);

      // 连续 8 帧 factor=0.15 平移（模拟惯性动画）
      for (var i = 0; i < 8; i++) {
        chart.onChartMove(const Offset(25, 0), smoothFactor: 0.15);
        await paintChartFrame(tester, chart);
      }

      final beforeReset = _rangeMax(chart);

      chart.onChartPanEnd();
      await paintChartFrame(tester, chart);
      final firstStep = _rangeMax(chart);
      expect(firstStep, isNot(closeTo(beforeReset, 0.01)));
      final afterReset = (await settlePanRange(tester)).last;

      await paintChartFrame(tester, chart);
      expect(_rangeMax(chart), afterReset, reason: '归位后连续帧不变');

      // 归位前后的值不同（8 帧 smooth 累积的滞后应相当显著）
      expect(beforeReset, isNot(closeTo(afterReset, 0.01)), reason: '归位前（插值滞后态）与归位后（精确态）的区间应不同');
    });
  });
}
