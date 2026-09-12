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

import 'package:example/src/router.dart';
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config.dart';
import '../providers/default_kline_config.dart';
import '../utils/screen_util.dart';
import 'common/kline_page_data_update_mixin.dart';
import 'components/flexi_kline_landscape_indicator_bar.dart';
import 'components/flexi_kline_landscape_setting_bar.dart';
import 'components/flexi_kline_mark_view.dart';
import 'components/market_ticker_landscape_view.dart';

class LandscapeKlinePage extends ConsumerStatefulWidget {
  const LandscapeKlinePage({
    super.key,
    required this.candleReq,
    this.configuration,
  });

  final KlineSpec candleReq;
  final IConfiguration? configuration;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _LandscapeKlinePageState();
}

class _LandscapeKlinePageState extends ConsumerState<LandscapeKlinePage>
    with KlinePageDataUpdateMixin<LandscapeKlinePage> {
  late final Size prevSize;
  late final FlexiKlineController controller;
  late final IIndicatorConfig indicatorConfig;
  @override
  FlexiKlineController get flexiKlineController => controller;

  @override
  void initState() {
    super.initState();
    setScreenLandscape();

    req = widget.candleReq;
    IConfiguration configuration = widget.configuration ??
        DefaultFlexiKlineConfiguration(
          ref: ref,
        );
    indicatorConfig = configuration as IIndicatorConfig;
    controller = FlexiKlineController(
      configuration: configuration,
      logger: LoggerImpl(
        tag: "LandscapeFlexiKline",
        debug: kDebugMode,
      ),
    );

    controller.onCrossI18nTooltipLabels = tooltipLables;

    controller.onLoadMoreCandles = loadMoreCandles;

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      initKlineData(req);
    });
  }

  @override
  void dispose() {
    // setScreenPortrait();
    super.dispose();
  }

  Future<void> exitPage() async {
    controller.storeFlexiKlineConfig();
    await setScreenPortrait();
    exit(true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        controller.logd('zp::: LandscapeKlinePage onPopInvoked:$didPop');
        exitPage();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: const SizedBox.shrink(),
          leadingWidth: 4.r,
          title: MarketTickerLandscapeView(
            instId: req.symbol,
            precision: req.precision,
            long: controller.theme.longColor,
            short: controller.theme.shortColor,
          ),
          centerTitle: false,
          titleSpacing: 0,
          toolbarHeight: 30.r,
          actions: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: exitPage,
              child: Container(
                width: 50.r,
                height: 30.r,
                alignment: AlignmentDirectional.center,
                child: Icon(
                  Icons.fullscreen_exit_rounded,
                  size: 28.r,
                ),
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size(ScreenUtil().screenWidth, 30.r),
            child: FlexiKlineLandscapeSettingBar(
              controller: controller,
              onTapTimeBar: onTapTimerBar,
            ),
          ),
        ),
        body: OrientationBuilder(
          builder: (context, orientation) {
            if (orientation == Orientation.portrait) {
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: controller.settingConfig.loading.strokeWidth,
                  backgroundColor:
                      controller.settingConfig.loading.backgroundColor,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    controller.settingConfig.loading.valueColor ??
                        controller.theme.textColor,
                  ),
                ),
              );
            }
            return SafeArea(
              top: false,
              left: true,
              right: false,
              bottom: true,
              child: _buildBodyView(context),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBodyView(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              controller.logd('zp::: LandscapeKlinePage:$constraints');
              // 设置固定布局模式以确保全屏时视图填满整个区域
              controller.setFixedLayoutMode(
                  Size(constraints.maxWidth, constraints.maxHeight));

              return FlexiKlineWidget(
                controller: controller,
                candle: indicatorConfig.candle,
                time: indicatorConfig.time,
                mainIndicators: indicatorConfig.mainIndicators,
                subIndicators: indicatorConfig.subIndicators,
                mainBackgroundBuilder: (context, controller) =>
                    FlexiKlineMarkView(
                  margin: EdgeInsetsDirectional.only(
                    bottom: 10.r,
                    start: 36.r,
                  ),
                ),
                mainForegroundBuilder: (context, controller) =>
                    _buildKlineMainForgroundView(context),
              );
            },
          ),
        ),
        SizedBox(
          width: 50.r,
          child: Stack(
            children: [
              FlexiKlineLandscapeIndicatorBar(
                controller: controller,
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildKlineMainForgroundView(BuildContext context) {
    return ValueListenableBuilder(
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
              dimension: controller.settingConfig.loading.size,
              child: CircularProgressIndicator(
                strokeWidth: controller.settingConfig.loading.strokeWidth,
                backgroundColor:
                    controller.settingConfig.loading.backgroundColor,
                valueColor: AlwaysStoppedAnimation<Color>(
                  controller.settingConfig.loading.valueColor ??
                      controller.theme.textColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
