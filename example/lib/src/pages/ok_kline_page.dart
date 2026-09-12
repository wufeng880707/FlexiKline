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

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flexi_formatter/flexi_formatter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config.dart';
import '../providers/default_kline_config.dart';
import '../providers/instruments_provider.dart';
import '../providers/trade_mark_provider.dart';
import '../theme/flexi_theme.dart';
import 'common/kline_page_data_update_mixin.dart';
import 'components/flexi_kline_draw_toolbar.dart';
import 'components/flexi_kline_indicator_bar.dart';
import 'components/flexi_kline_mark_view.dart';
import 'components/flexi_kline_setting_bar.dart';
import 'components/market_ticker_view.dart';
import 'components/trading_pair_select_title.dart';
import 'index_page.dart';

class OkKlinePage extends ConsumerStatefulWidget {
  const OkKlinePage({
    super.key,
    this.instId = 'BTC-USDT',
  });

  final String instId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OkKlinePageState();
}

class _OkKlinePageState extends ConsumerState<OkKlinePage>
    with KlinePageDataUpdateMixin<OkKlinePage> {
  late final FlexiKlineController controller;
  late final DefaultFlexiKlineConfiguration configuration;
  late final TradeMarkDataManager _tradeMarkManager;
  bool isFullScreen = false;

  @override
  FlexiKlineController get flexiKlineController => controller;

  @override
  void initState() {
    super.initState();

    configuration = DefaultFlexiKlineConfiguration(ref: ref);
    controller = FlexiKlineController(
      configuration: configuration,
      logger: LoggerImpl(
        tag: "OkFlexiKline",
        debug: kDebugMode,
      ),
    );

    final p = ref.read(instrumentsMgrProvider.notifier).getPrecision(
          widget.instId,
        );
    final m15TimeBar = configuration
        .getTimeBarConfigs()
        .firstWhere((e) => e.debugLabel == '15m');

    req = KlineSpec(
      symbol: widget.instId,
      interval: m15TimeBar,
      precision: p ?? 2,
      limit: 300,
    );

    controller.onCrossCustomTooltip = onCrossCustomTooltip;

    controller.onLoadMoreCandles = loadMoreCandles;

    _tradeMarkManager = TradeMarkDataManager(controller);
    controller.intervalListenable.addListener(_onTimeBarChanged);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      initKlineData(req);
    });
  }

  void _onTimeBarChanged() {
    _tradeMarkManager.onTimeBarChanged(controller.intervalListenable.value);
  }

  @override
  void dispose() {
    controller.intervalListenable.removeListener(_onTimeBarChanged);
    _tradeMarkManager.dispose();
    controller.dispose();
    super.dispose();
  }

  void setFullScreen() {
    setState(() {
      isFullScreen = !isFullScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = ref.watch(themeProvider);
    ref.listen(defaultKlineThemeProvider, (previous, next) async {
      if (previous != next) {
        controller.storeFlexiKlineConfig();
        controller.requestRepaint();
      }
    });
    return Scaffold(
      backgroundColor: theme.pageBg,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            mainNavScaffoldKey.currentState?.openDrawer();
          },
          child: const Icon(Icons.menu_outlined),
        ),
        title: TradingPairSelectTitle(
          instId: req.symbol,
          onChangeTradingPair: onChangeTradingSymbol,
        ),
        centerTitle: true,
      ),
      body: EasyRefresh(
        onRefresh: () async {
          req = req.copyWith(from: null, to: null);
          await initKlineData(req, reset: true);
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            // if (isFullScreen) {
            //   controller.setFixedSize(
            //     Size(constraints.maxWidth, constraints.maxHeight - 30.r),
            //   );
            // } else {
            //   controller.exitFixedSize();
            // }
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Visibility(
                    visible: !isFullScreen,
                    child: MarketTickerView(
                      instId: req.symbol,
                      precision: req.precision,
                    ),
                  ),
                  Visibility(
                    visible: !isFullScreen,
                    child: FlexiKlineSettingBar(
                      controller: controller,
                      onTapTimeBar: onTapTimerBar,
                    ),
                  ),
                  FlexiKlineWidget(
                    controller: controller,
                    candle: configuration.candle,
                    time: configuration.time,
                    mainIndicators: configuration.mainIndicators,
                    subIndicators: configuration.subIndicators,
                    mainBackgroundBuilder: (context, controller) =>
                        FlexiKlineMarkView(
                      margin: EdgeInsetsDirectional.only(
                        bottom: 10.r,
                        start: 36.r,
                      ),
                    ),
                    mainForegroundBuilder: (context, controller) =>
                        _buildKlineMainForgroundView(context),
                    onDoubleTap: setFullScreen,
                    drawToolbar: FlexiKlineDrawToolbar(
                      controller: controller,
                    ),
                  ),
                  FlexiKlineIndicatorBar(
                    height: 30.r,
                    controller: controller,
                  ),
                  Visibility(
                    visible: !isFullScreen,
                    child: Container(
                      height: 200,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            key: const ValueKey('OkConfigStore'),
            heroTag: "Ok",
            backgroundColor: theme.cardBg,
            foregroundColor: theme.t1,
            mini: true,
            onPressed: () {
              controller.storeFlexiKlineConfig();
            },
            child: Text(
              'Store',
              style: theme.t1s14w400,
            ),
          ),
        ],
      ),
    );
  }

  /// 构建Kline前景View
  Widget _buildKlineMainForgroundView(BuildContext context) {
    final theme = ref.watch(themeProvider);
    return Stack(
      alignment: AlignmentDirectional.center,
      children: [
        /// 全屏快捷按钮
        Positioned(
          left: 8.r,
          bottom: 8.r,
          width: 28.r,
          height: 28.r,
          child: IconButton(
            // constraints: BoxConstraints.tight(Size(28.r, 28.r)),
            padding: EdgeInsets.zero,
            style:
                theme.circleBtnStyle(bg: theme.markBg.withValues(alpha: 0.6)),
            iconSize: 16.r,
            icon: Icon(isFullScreen
                ? Icons.close_fullscreen_outlined
                : Icons.open_in_full_rounded),
            onPressed: setFullScreen,
          ),
        ),

        /// 回到初始位置
        Positioned(
          left: 80.r,
          right: 0,
          bottom: 8.r,
          child: ValueListenableBuilder(
            valueListenable: controller.isFirstCandleMovedOffScreenListenable,
            builder: (context, value, child) => Offstage(
              offstage: !value,
              child: SizedBox(
                width: 28.r,
                height: 28.r,
                child: IconButton(
                  // constraints: BoxConstraints.tight(Size(28.r, 28.r)),
                  padding: EdgeInsets.zero,
                  style: theme.circleBtnStyle(
                    bg: theme.markBg.withValues(alpha: 0.6),
                  ),
                  iconSize: 16.r,
                  icon: const Icon(Icons.keyboard_double_arrow_right_outlined),
                  onPressed: controller.requestMoveToInitialPosition,
                ),
              ),
            ),
          ),
        ),

        /// Loading
        ValueListenableBuilder(
          valueListenable: controller.loadingStateListenable,
          builder: (context, loadingState, child) {
            return Offstage(
              offstage: !loadingState.showLoading,
              child: Container(
                key: const ValueKey('loadingView'),
                alignment: loadingState == KlineLoadingState.initLoading
                    ? AlignmentDirectional.center
                    : AlignmentDirectional.centerStart,
                padding: EdgeInsetsDirectional.all(32.r),
                child: SizedBox.square(
                  dimension: 28.r,
                  child: CircularProgressIndicator(
                    strokeWidth: 3.r,
                    backgroundColor: theme.markBg,
                    valueColor: AlwaysStoppedAnimation<Color>(theme.t1),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  List<TooltipInfo>? onCrossCustomTooltip(
    FlexiCandleModel? current, {
    FlexiCandleModel? prev,
  }) {
    if (current == null) return [];

    final infos = controller.generateTooltipInfoListByLabels(
      tooltipLables(),
      model: current,
      pre: prev,
    );
    final textStyle = controller.crossConfig.tooltipConfig.style.ensure(
      controller.theme.tooltipTextColor,
    );
    _appendTradeMarkTooltipInfos(
      infos,
      current,
      labelStyle: textStyle,
      buyValueStyle: textStyle.copyWith(color: controller.theme.longColor),
      sellValueStyle: textStyle.copyWith(color: controller.theme.shortColor),
      precision: req.precision,
    );
    return infos;
  }

  void _appendTradeMarkTooltipInfos(
    List<TooltipInfo> infos,
    FlexiCandleModel current, {
    required TextStyle labelStyle,
    required TextStyle buyValueStyle,
    required TextStyle sellValueStyle,
    required int precision,
  }) {
    final marks = _tradeMarkManager.groupedMarks[current.ts];
    if (marks == null || marks.isEmpty) return;

    final buy = marks.buyMark;
    if (buy != null) {
      infos.add(
        TooltipInfo(
          label: buy.count > 1 ? '买入(${buy.count})' : '买入',
          labelStyle: labelStyle,
          value: formatPrice(
            buy.price.toDecimal(),
            precision: precision,
            cutInvalidZero: false,
          ),
          valueStyle: buyValueStyle,
        ),
      );
    }

    final sell = marks.sellMark;
    if (sell != null) {
      infos.add(
        TooltipInfo(
          label: sell.count > 1 ? '卖出(${sell.count})' : '卖出',
          labelStyle: labelStyle,
          value: formatPrice(
            sell.price.toDecimal(),
            precision: precision,
            cutInvalidZero: false,
          ),
          valueStyle: sellValueStyle,
        ),
      );
    }
  }

  @override
  Future<void> initKlineData(KlineSpec request, {bool reset = false}) async {
    await super.initKlineData(request, reset: reset);
    _injectTestTradeMarks();
  }

  void _injectTestTradeMarks() {
    final klineData = controller.klineData;
    if (!klineData.canPaintChart) return;

    if (!controller.hasAddedMainIndicator(tradeMarkIndicatorKey)) {
      controller.showMainIndicator(tradeMarkIndicatorKey);
    }

    final marks = createTestTradeMarks(klineData);
    _tradeMarkManager.onTimeBarChanged(klineData.spec.interval);
    _tradeMarkManager.setRawMarks(marks);
  }
}
