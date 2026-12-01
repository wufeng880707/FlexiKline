import 'dart:math' as math;

import 'package:flexi_kline/flexi_kline.dart';

/// 交易标记数据管理
///
/// 负责原始交易数据的存储、按 interval 分组，以及注入到 controller。
/// 使用方式:
/// 1. 创建 TradeMarkDataManager 实例
/// 2. 调用 setRawMarks() 设置原始数据
/// 3. 监听 controller.intervalListenable，interval 变化时调用 regroup()
/// 4. 分组结果自动通过 setBusinessData 注入到 controller
class TradeMarkDataManager {
  TradeMarkDataManager(this._controller);

  final FlexiKlineController _controller;

  List<TradeMarkData> _rawMarks = [];
  ITimeInterval? _currentTimeBar;
  Map<int, CandleTradeMarks> _groupedMarks = const {};

  List<TradeMarkData> get rawMarks => _rawMarks;
  Map<int, CandleTradeMarks> get groupedMarks => _groupedMarks;

  /// 设置原始交易标记数据并按当前 interval 分组
  void setRawMarks(List<TradeMarkData> marks) {
    _rawMarks = marks;
    _regroup();
  }

  /// 清空数据
  void clear() {
    _rawMarks = [];
    _groupedMarks = const {};
    _controller.removeBusinessData(tradeMarkIndicatorKey);
  }

  /// 当 interval 变化时调用，重新分组并注入
  void onTimeBarChanged(ITimeInterval? interval) {
    if (interval == null || interval == _currentTimeBar) return;
    _currentTimeBar = interval;
    _regroup();
  }

  void _regroup() {
    final interval = _currentTimeBar;
    if (interval == null || _rawMarks.isEmpty) {
      _groupedMarks = const {};
      _controller.removeBusinessData(tradeMarkIndicatorKey);
      return;
    }

    _groupedMarks = groupTradeMarksByKlineData(
      _rawMarks,
      _controller.klineData,
      fallbackInterval: interval,
    );
    _controller.setBusinessData(tradeMarkIndicatorKey, _groupedMarks);
  }

  void dispose() {
    _rawMarks = [];
    _groupedMarks = const {};
  }
}

/// 按 interval 分组交易标记数据（纯函数，可在 isolate 中执行）
Map<int, CandleTradeMarks> groupTradeMarksByTimeBar(
  List<TradeMarkData> marks,
  ITimeInterval interval,
) {
  if (marks.isEmpty) return const {};

  final ms = interval.milliseconds;
  final result = <int, CandleTradeMarks>{};

  for (final mark in marks) {
    final candleTime = (mark.timestamp ~/ ms) * ms;
    _mergeTradeMark(result, candleTime, mark);
  }

  return result;
}

/// 按当前 K 线真实时间戳分组交易标记。
///
/// 绘制层使用 `groupedMarks[candle.ts]` 精确读取数据，所以这里必须把订单
/// 时间对齐到当前列表里的 candle.ts，而不是只按 interval 数学取整。
Map<int, CandleTradeMarks> groupTradeMarksByKlineData(
  List<TradeMarkData> marks,
  KlineData klineData, {
  ITimeInterval? fallbackInterval,
}) {
  if (marks.isEmpty) return const {};
  if (klineData.list.isEmpty || !klineData.spec.interval.isValid) {
    if (fallbackInterval == null) return const {};
    return groupTradeMarksByTimeBar(marks, fallbackInterval);
  }

  final result = <int, CandleTradeMarks>{};
  for (final mark in marks) {
    final indexValue = klineData.timestampToFloatIndex(mark.timestamp);
    if (indexValue == null) continue;

    final index = indexValue.truncate();
    if (index < 0 || index >= klineData.list.length) continue;

    _mergeTradeMark(result, klineData.list[index].ts, mark);
  }

  return result;
}

void _mergeTradeMark(
  Map<int, CandleTradeMarks> result,
  int candleTime,
  TradeMarkData mark,
) {
  final current = result[candleTime] ?? const CandleTradeMarks();

  if (mark.type == TradeType.buy) {
    result[candleTime] = CandleTradeMarks(
      buyMark: current.buyMark?.merge(mark) ?? mark,
      sellMark: current.sellMark,
    );
  } else {
    result[candleTime] = CandleTradeMarks(
      buyMark: current.buyMark,
      sellMark: current.sellMark?.merge(mark) ?? mark,
    );
  }
}

/// 生成模拟"最近下单"的交易标记
///
/// 模拟最近一段时间的买卖订单，直接使用 K 线真实时间戳和价格，
/// 确保标记精确落在真实蜡烛上。
List<TradeMarkData> createTestTradeMarks(KlineData klineData) {
  if (klineData.list.isEmpty) return [];

  final list = klineData.list;
  final len = list.length;
  final rng = math.Random(42);
  final marks = <TradeMarkData>[];

  void addMark({
    required FlexiCandleModel candle,
    required TradeType type,
    required double price,
    required double volume,
    required String orderId,
  }) {
    marks.add(
      TradeMarkData(
        timestamp: candle.ts,
        type: type,
        price: double.parse(price.toStringAsFixed(2)),
        maxPrice: candle.high.toDouble(),
        volume: double.parse(volume.toStringAsFixed(4)),
        orderId: orderId,
      ),
    );
  }

  // KlineData 按时间倒序保存，list.first 是最新蜡烛。
  // 示例数据应落在默认首屏附近，否则会被生成到很旧的 K 线区域。
  final latestWindow = math.min(80, len);
  final dualStart = latestWindow > 14 ? 2 : 0;

  // 稳定生成一组同一根蜡烛同时有买入和卖出的记录，
  // 方便验证蜡烛详情底部同时展示买卖成交价。
  final dualMarkCount = math.min(12, latestWindow - dualStart);
  for (int n = 0; n < dualMarkCount; n++) {
    final idx = dualStart + n;
    final candle = list[idx];
    final high = candle.high.toDouble();
    final low = candle.low.toDouble();
    final range = high - low;
    final buyPrice = low + range * 0.25;
    final sellPrice = high - range * 0.25;

    addMark(
      candle: candle,
      type: TradeType.buy,
      price: buyPrice,
      volume: 0.02 + n * 0.003,
      orderId: 'dual_buy_${candle.ts}_$n',
    );
    addMark(
      candle: candle,
      type: TradeType.sell,
      price: sellPrice,
      volume: 0.015 + n * 0.002,
      orderId: 'dual_sell_${candle.ts}_$n',
    );
  }

  // 生成约 15~25 笔订单，仍限制在最新窗口内，保证示例首屏可见。
  final orderCount = 15 + rng.nextInt(11);

  for (int n = 0; n < orderCount; n++) {
    final idx = rng.nextInt(latestWindow);
    final candle = list[idx];
    final isBuy = rng.nextBool();

    final high = candle.high.toDouble();
    final low = candle.low.toDouble();
    final range = high - low;
    // 买单偏低位成交，卖单偏高位成交
    final price = isBuy
        ? low + range * rng.nextDouble() * 0.4
        : high - range * rng.nextDouble() * 0.4;
    final volume = 0.01 + rng.nextDouble() * 0.5;

    addMark(
      candle: candle,
      type: isBuy ? TradeType.buy : TradeType.sell,
      price: price,
      volume: volume,
      orderId: '${isBuy ? "buy" : "sell"}_${candle.ts}_$n',
    );
  }

  // 在最新蜡烛附近密集放几笔（模拟刚刚下单）
  final denseCount = math.min(5, latestWindow);
  for (int n = 0; n < denseCount; n++) {
    final idx = rng.nextInt(math.min(10, latestWindow));
    final candle = list[idx];
    final isBuy = n % 2 == 0;
    final high = candle.high.toDouble();
    final low = candle.low.toDouble();
    final price = isBuy ? low : high;
    final volume = 0.05 + rng.nextDouble() * 0.3;

    addMark(
      candle: candle,
      type: isBuy ? TradeType.buy : TradeType.sell,
      price: price,
      volume: volume,
      orderId: 'recent_${isBuy ? "buy" : "sell"}_$n',
    );
  }

  return marks;
}
