import 'dart:math' as math;

import 'package:flexi_kline/flexi_kline.dart';

/// 持仓数据管理
///
/// 负责持仓数据的存储及通过 [BusinessOverlayBinding] 注入到 controller。
class PositionDataManager {
  PositionDataManager(this._controller);

  final FlexiKlineController _controller;

  List<PositionData> _positions = [];
  List<PositionData> get positions => _positions;

  void setPositions(List<PositionData> positions) {
    _positions = positions;
    _controller.syncBusinessOverlays(
      _positions.map((position) => PositionOverlay(data: position)),
      type: BusinessOverlayType.position,
    );
  }

  void removePosition(String positionId) {
    _positions = _positions.where((p) => p.positionId != positionId).toList();
    _controller.removeBusinessOverlay(positionId);
  }

  void updatePositionPrice(
    String positionId,
    double newPrice, {
    TpSlDragTarget? target,
  }) {
    _positions = _positions.map((position) {
      if (position.positionId != positionId) return position;
      return switch (target) {
        TpSlDragTarget.tp => position.copyWith(tpPrice: newPrice),
        TpSlDragTarget.sl => position.copyWith(slPrice: newPrice),
        null => position.copyWith(entryPrice: newPrice),
      };
    }).toList();

    final updated =
        _positions.firstWhere((position) => position.positionId == positionId);
    _controller.updateBusinessOverlay(PositionOverlay(data: updated));
  }

  void clear() {
    _positions = [];
    _controller.removeBusinessOverlayByType(BusinessOverlayType.position);
  }

  void dispose() {
    _positions = [];
  }
}

/// 生成模拟持仓数据
List<PositionData> createTestPositions(KlineData klineData) {
  if (klineData.list.isEmpty) return [];

  final list = klineData.list;
  final rng = math.Random(456);

  // KlineData 按时间倒序保存，list.first 是最新蜡烛。
  // 示例持仓价格按最新窗口的整体价格范围生成，保证 entry/TP/SL 首屏稳定可见。
  final latestWindow = math.min(60, list.length);
  var high = list.first.high.toDouble();
  var low = list.first.low.toDouble();
  for (int i = 1; i < latestWindow; i++) {
    final candle = list[i];
    high = math.max(high, candle.high.toDouble());
    low = math.min(low, candle.low.toDouble());
  }
  final range = (high - low).abs();
  final unit = range > 0 ? range : list.first.close.toDouble() * 0.002;
  final base = range > 0 ? low + range * 0.5 : list.first.close.toDouble();

  final positions = <PositionData>[
    PositionData(
      positionId: 'long_pos_1',
      side: PositionSide.long,
      entryPrice: double.parse(
        (base - unit * (0.05 + rng.nextDouble() * 0.04))
            .toStringAsFixed(klineData.precision),
      ),
      quantity: 0.5,
      pnl: 150.0 + rng.nextDouble() * 100,
      tpPrice: double.parse(
        (base + unit * (0.08 + rng.nextDouble() * 0.04))
            .toStringAsFixed(klineData.precision),
      ),
      slPrice: double.parse(
        (base - unit * (0.18 + rng.nextDouble() * 0.04))
            .toStringAsFixed(klineData.precision),
      ),
      label: 'BTC多',
    ),
    PositionData(
      positionId: 'short_pos_1',
      side: PositionSide.short,
      entryPrice: double.parse(
        (base + unit * (0.05 + rng.nextDouble() * 0.04))
            .toStringAsFixed(klineData.precision),
      ),
      quantity: 0.3,
      pnl: -(50.0 + rng.nextDouble() * 80),
      tpPrice: double.parse(
        (base - unit * (0.08 + rng.nextDouble() * 0.04))
            .toStringAsFixed(klineData.precision),
      ),
      slPrice: double.parse(
        (base + unit * (0.18 + rng.nextDouble() * 0.04))
            .toStringAsFixed(klineData.precision),
      ),
      label: 'BTC空',
    ),
  ];

  return positions;
}
