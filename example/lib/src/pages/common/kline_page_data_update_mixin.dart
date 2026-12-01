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

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:example/src/config.dart';
import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../../models/export.dart';
import '../../providers/instruments_provider.dart';
import '../../repo/okx_api.dart' as api;
import '../../repo/okx_ws.dart';

abstract interface class IKlinePage {
  FlexiKlineController get flexiKlineController;
}

mixin KlinePageDataUpdateMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T>
    implements IKlinePage {
  late KlineSpec req;

  CancelToken? cancelToken;

  OkxKlineWsClient? _klineWsClient;
  StreamSubscription<List<CandleModel>>? _klineWsSubscription;
  int _klineRequestSequence = 0;

  @override
  void dispose() {
    cancelToken?.cancel();
    _stopKlineRealtime();
    super.dispose();
  }

  Future<void> initKlineData(KlineSpec request, {bool reset = false}) async {
    final requestSequence = ++_klineRequestSequence;
    _stopKlineRealtime();
    flexiKlineController.switchKlineData(request, useCacheFirst: !reset);

    cancelToken?.cancel();
    final token = CancelToken();
    cancelToken = token;
    final resp = await api.getMarketCandles(request, cancelToken: token);
    if (identical(cancelToken, token)) {
      cancelToken = null;
    }
    if (!mounted ||
        requestSequence != _klineRequestSequence ||
        token.isCancelled ||
        flexiKlineController.klineData.spec.key != request.key) {
      return;
    }
    if (resp.success && resp.data != null && resp.data!.isNotEmpty) {
      flexiKlineController.replaceKlineData(request, resp.data!);
      if (realTimeUpdateKlineData &&
          flexiKlineController.klineData.spec.key == request.key) {
        _startKlineRealtime(flexiKlineController.klineData.spec);
      }
    } else {
      flexiKlineController.stopLoading(spec: request);
      if (resp.msg.isNotEmpty) {
        SmartDialog.showToast(resp.msg);
      }
    }
  }

  /// 更新历史行情的蜡烛数据
  /// [request] 请求[after]时间戳之前（更旧的数据）的分页内容
  Future<void> loadMoreCandles(KlineSpec request) async {
    // await Future.delayed(const Duration(milliseconds: 2000)); // 模拟延时, 展示loading
    final token = CancelToken();
    cancelToken = token;
    final resp = await api.getHistoryCandles(request, cancelToken: token);
    if (identical(cancelToken, token)) {
      cancelToken = null;
    }
    if (!mounted || token.isCancelled) return;
    if (resp.success && resp.data != null && resp.data!.isNotEmpty) {
      flexiKlineController.prependHistoryKlineData(request, resp.data!);
    } else {
      flexiKlineController.stopLoading(spec: request);
      if (resp.msg.isNotEmpty) {
        SmartDialog.showToast(resp.msg);
      }
    }
  }

  void _startKlineRealtime(KlineSpec request) {
    _klineWsClient = OkxKlineWsClient();
    _klineWsSubscription = _klineWsClient!
        .subscribeCandles(request)
        .listen(
          (candles) {
            if (!mounted || candles.isEmpty) return;
            if (flexiKlineController.klineData.spec.key != request.key) return;
            flexiKlineController.updateLatestKlineData(request, candles);
          },
          onError: (Object error, StackTrace stackTrace) {
            // 实时连接失败不阻塞 REST 首屏行情，下一轮由 WS 客户端自动重连。
          },
        );
  }

  void _stopKlineRealtime() {
    unawaited(_klineWsSubscription?.cancel());
    _klineWsSubscription = null;
    unawaited(_klineWsClient?.close());
    _klineWsClient = null;
  }

  /// 交易对变更回调
  void onChangeTradingSymbol(MarketTicker ticker) {
    final p = ref
        .read(instrumentsMgrProvider.notifier)
        .getPrecision(ticker.instId);
    req = KlineSpec(
      symbol: ticker.instId,
      interval: req.interval,
      precision: p ?? ticker.precision,
    );
    initKlineData(req);
    setState(() {});
  }

  /// TimerBar变更回调
  void onTapTimerBar(ITimeInterval interval) {
    try {
      req = req.copyWith(interval: interval);
      setState(() {});
      initKlineData(req);
    } catch (_) {}
  }
}
