import 'dart:math' as math;

import 'package:flexi_kline/flexi_kline.dart';

/// 委托订单数据管理
///
/// 负责委托订单数据的存储及通过 [BusinessOverlayBinding] 注入到 controller。
class PendingOrderDataManager {
  PendingOrderDataManager(this._controller);

  final FlexiKlineController _controller;

  List<PendingOrderData> _orders = [];
  List<PendingOrderData> get orders => _orders;

  void setOrders(List<PendingOrderData> orders) {
    _orders = orders;
    _controller.syncBusinessOverlays(
      _orders.map((order) => PendingOrderOverlay(data: order)),
      type: BusinessOverlayType.pendingOrder,
    );
  }

  void addOrder(PendingOrderData order) {
    _orders = [..._orders, order];
    _controller.addBusinessOverlay(PendingOrderOverlay(data: order));
  }

  void removeOrder(String orderId) {
    _orders = _orders.where((o) => o.id != orderId).toList();
    _controller.removeBusinessOverlay(orderId);
  }

  void updateOrderPrice(String orderId, double newPrice) {
    _orders = _orders.map((o) {
      if (o.id == orderId) return o.copyWith(price: newPrice);
      return o;
    }).toList();
    // 原地更新单个 overlay，保持当前编辑/拖拽状态
    final updated = _orders.firstWhere((o) => o.id == orderId);
    _controller.updateBusinessOverlay(PendingOrderOverlay(data: updated));
  }

  void clear() {
    _orders = [];
    _controller.removeBusinessOverlayByType(BusinessOverlayType.pendingOrder);
  }

  void dispose() {
    _orders = [];
  }
}

/// 生成模拟委托订单
List<PendingOrderData> createTestPendingOrders(KlineData klineData) {
  if (klineData.list.isEmpty) return [];

  final list = klineData.list;
  final rng = math.Random(123);

  // KlineData 按时间倒序保存，首屏默认展示最新区间。
  // 委托价格按最新窗口的整体价格范围生成，避免落到当前主图价格区间外。
  final latestWindow = math.min(60, list.length);
  var high = list.first.high.toDouble();
  var low = list.first.low.toDouble();
  for (int i = 1; i < latestWindow; i++) {
    final candle = list[i];
    high = math.max(high, candle.high.toDouble());
    low = math.min(low, candle.low.toDouble());
  }
  final range = (high - low).abs();
  final step = range > 0 ? range / 8 : list.first.close.toDouble() * 0.002;
  final midPrice = range > 0 ? low + range * 0.5 : list.first.close.toDouble();

  final orders = <PendingOrderData>[];

  for (int i = 1; i <= 3; i++) {
    final offset = step * (0.4 + rng.nextDouble() * 0.5) * i;
    orders.add(PendingOrderData(
      id: 'buy_limit_$i',
      side: OrderSide.buy,
      price: double.parse(
          (midPrice - offset).toStringAsFixed(klineData.precision)),
      quantity: double.parse((0.1 + rng.nextDouble() * 0.5).toStringAsFixed(4)),
      label: '限价',
    ));
  }

  for (int i = 1; i <= 2; i++) {
    final offset = step * (0.4 + rng.nextDouble() * 0.5) * i;
    orders.add(PendingOrderData(
      id: 'sell_limit_$i',
      side: OrderSide.sell,
      price: double.parse(
          (midPrice + offset).toStringAsFixed(klineData.precision)),
      quantity: double.parse((0.1 + rng.nextDouble() * 0.5).toStringAsFixed(4)),
      label: '限价',
    ));
  }

  return orders;
}
