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
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flexi_kline/flexi_kline.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

const okxBusinessWsUrl = 'wss://ws.okx.com:8443/ws/v5/business';

class OkxKlineWsClient {
  OkxKlineWsClient({this.url = okxBusinessWsUrl});

  final String url;
  final _controller = StreamController<List<CandleModel>>.broadcast();

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  KlineSpec? _spec;
  int _reconnectAttempt = 0;
  int _connectionId = 0;
  bool _closed = false;

  Stream<List<CandleModel>> subscribeCandles(KlineSpec spec) {
    _spec = spec.initial();
    _connect();
    return _controller.stream;
  }

  Future<void> close() async {
    _closed = true;
    _heartbeatTimer?.cancel();
    _reconnectTimer?.cancel();
    _heartbeatTimer = null;
    _reconnectTimer = null;
    await _subscription?.cancel();
    _subscription = null;
    await _channel?.sink.close();
    _channel = null;
    if (!_controller.isClosed) {
      await _controller.close();
    }
  }

  void _connect() {
    final spec = _spec;
    if (_closed || spec == null) return;

    _heartbeatTimer?.cancel();
    _subscription?.cancel();
    _channel?.sink.close();

    final connectionId = ++_connectionId;
    final channel = WebSocketChannel.connect(Uri.parse(url));
    _channel = channel;
    _subscription = channel.stream.listen(
      (message) {
        if (connectionId != _connectionId) return;
        _handleMessage(message);
      },
      onError: (Object error, StackTrace stackTrace) {
        if (connectionId != _connectionId) return;
        if (!_controller.isClosed) _controller.addError(error, stackTrace);
        _scheduleReconnect(connectionId);
      },
      onDone: () => _scheduleReconnect(connectionId),
    );

    unawaited(
      channel.ready
          .then((_) {
            if (_closed || connectionId != _connectionId) return;
            _reconnectAttempt = 0;
            _sendSubscribe(spec);
            _startHeartbeat();
          })
          .catchError((Object error, StackTrace stackTrace) {
            if (connectionId != _connectionId) return;
            if (!_controller.isClosed) _controller.addError(error, stackTrace);
            _scheduleReconnect(connectionId);
          }),
    );
  }

  void _sendSubscribe(KlineSpec spec) {
    _channel?.sink.add(
      jsonEncode({
        'op': 'subscribe',
        'args': [
          {'channel': spec.okxCandleChannel, 'instId': spec.symbol},
        ],
      }),
    );
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      _channel?.sink.add('ping');
    });
  }

  void _handleMessage(dynamic message) {
    if (_closed) return;
    final candles = parseOkxKlineWsCandles(message);
    if (candles.isNotEmpty && !_controller.isClosed) {
      _controller.add(candles);
    }
  }

  void _scheduleReconnect(int connectionId) {
    if (_closed ||
        connectionId != _connectionId ||
        _spec == null ||
        _reconnectTimer?.isActive == true) {
      return;
    }
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
    final seconds = math.min(30, 1 << math.min(_reconnectAttempt, 5));
    _reconnectAttempt++;
    _reconnectTimer = Timer(Duration(seconds: seconds), () {
      _reconnectTimer = null;
      _connect();
    });
  }
}

List<CandleModel> parseOkxKlineWsCandles(dynamic message) {
  final text = _messageText(message);
  if (text == null || text == 'pong') return const [];

  final dynamic json;
  try {
    json = jsonDecode(text);
  } on FormatException {
    return const [];
  }
  if (json is! Map<String, dynamic>) return const [];

  final data = json['data'];
  if (data is! List<dynamic> || data.isEmpty) return const [];

  try {
    return CandleModel.fromDataList(data)
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  } on Object {
    return const [];
  }
}

String? _messageText(dynamic message) {
  if (message is String) return message;
  if (message is Uint8List) return utf8.decode(message);
  if (message is List<int>) return utf8.decode(message);
  return null;
}

extension OkxKlineSpecWsChannel on KlineSpec {
  String get okxCandleChannel => 'candle${interval.debugLabel}';
}
