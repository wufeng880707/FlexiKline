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

part of 'core.dart';

typedef FlexiLoggerProvider = IFlexiLogger? Function();

/// Owns the mutable [KlineDataPipeline] lifecycle for [StateBinding].
///
/// StateBinding keeps the public data/cache API; this host is only responsible
/// for binding the current [KlineData] to one live pipeline instance.
final class KlineDataPipelineHost {
  KlineDataPipelineHost({
    required IndicatorPaintObjectManager manager,
    required KlineData initialData,
    required Duration interval,
    required FlexiLoggerProvider loggerProvider,
    required void Function({required bool replace}) onCandlesMerged,
    required void Function() onComputed,
  })  : _manager = manager,
        _interval = interval,
        _loggerProvider = loggerProvider,
        _onCandlesMerged = onCandlesMerged,
        _onComputed = onComputed {
    _pipeline = _createPipeline(initialData);
  }

  final IndicatorPaintObjectManager _manager;
  final Duration _interval;
  final FlexiLoggerProvider _loggerProvider;
  final void Function({required bool replace}) _onCandlesMerged;
  final void Function() _onComputed;

  late KlineDataPipeline _pipeline;

  void replaceData(KlineData data, {required bool start}) {
    _pipeline.dispose();
    _pipeline = _createPipeline(data);
    if (start) _pipeline.start();
  }

  void start() => _pipeline.start();

  void dispose() => _pipeline.dispose();

  void invalidateAll() => _pipeline.invalidateAll();

  void recompute(IndicatorCalculator calculator) => _pipeline.recompute(calculator);

  void replace(List<ICandleModel> list) => _pipeline.replace(list);

  void updateLatest(List<ICandleModel> list) => _pipeline.updateLatest(list);

  void appendHistory(List<ICandleModel> list) => _pipeline.appendHistory(list);

  KlineDataPipeline _createPipeline(KlineData data) {
    return KlineDataPipeline(
      data,
      _manager,
      interval: _interval,
      logger: _loggerProvider(),
      onCandlesMerged: _onCandlesMerged,
      onComputed: _onComputed,
    );
  }
}
