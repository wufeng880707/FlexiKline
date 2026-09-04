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

import 'dart:convert';

import 'package:flexi_kline/flexi_kline.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('config serialization', () {
    for (final entry in _configCases()) {
      test('${entry.name} toJson/fromJson round-trip keeps json stable', () {
        entry.expectRoundTrip();
      });
    }
  });

  group('indicator param serialization', () {
    for (final entry in _indicatorParamCases()) {
      test('${entry.name} toJson/fromJson round-trip keeps json stable', () {
        entry.expectRoundTrip();
      });
    }
  });
}

List<_JsonRoundTripCase<Object>> _configCases() {
  return [
    _case<CrossConfig>('CrossConfig', const CrossConfig(), CrossConfig.fromJson, (value) => value.toJson()),
    _case<DrawConfig>('DrawConfig', const DrawConfig(), DrawConfig.fromJson, (value) => value.toJson()),
    _case<FlexiKlineConfig>(
      'FlexiKlineConfig',
      FlexiKlineConfig.defaultConfig(),
      FlexiKlineConfig.fromJson,
      (value) => value.toJson(),
    ),
    _case<GestureConfig>('GestureConfig', GestureConfig(), GestureConfig.fromJson, (value) => value.toJson()),
    _case<GradientConfig>(
        'GradientConfig', GradientPresets.lineChart, GradientConfig.fromJson, (value) => value.toJson()),
    _case<GridConfig>('GridConfig', const GridConfig(), GridConfig.fromJson, (value) => value.toJson()),
    _case<LineConfig>('LineConfig', const LineConfig(), LineConfig.fromJson, (value) => value.toJson()),
    _case<LoadingConfig>('LoadingConfig', const LoadingConfig(), LoadingConfig.fromJson, (value) => value.toJson()),
    _case<MagnifierConfig>(
        'MagnifierConfig', const MagnifierConfig(), MagnifierConfig.fromJson, (value) => value.toJson()),
    _case<MarkConfig>('MarkConfig', const MarkConfig(), MarkConfig.fromJson, (value) => value.toJson()),
    _case<PaintConfig>('PaintConfig', const PaintConfig(), PaintConfig.fromJson, (value) => value.toJson()),
    _case<PointConfig>('PointConfig', const PointConfig(), PointConfig.fromJson, (value) => value.toJson()),
    _case<SettingConfig>('SettingConfig', const SettingConfig(), SettingConfig.fromJson, (value) => value.toJson()),
    _case<TextAreaConfig>('TextAreaConfig', const TextAreaConfig(), TextAreaConfig.fromJson, (value) => value.toJson()),
    _case<TextAreaConfig>(
      'TextAreaConfig.decorated',
      const TextAreaConfig(
        style: TextStyle(
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.dashed,
        ),
      ),
      TextAreaConfig.fromJson,
      (value) => value.toJson(),
    ),
    _case<TipsConfig>('TipsConfig', const TipsConfig(), TipsConfig.fromJson, (value) => value.toJson()),
    _case<ToleranceConfig>('ToleranceConfig', ToleranceConfig(), ToleranceConfig.fromJson, (value) => value.toJson()),
    _case<TooltipConfig>(
      'TooltipConfig',
      const TooltipConfig(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        radius: BorderRadius.zero,
        style: TextStyle(fontSize: 12),
      ),
      TooltipConfig.fromJson,
      (value) => value.toJson(),
    ),
  ];
}

List<_JsonRoundTripCase<Object>> _indicatorParamCases() {
  return [
    _case<AVLParam>('AVLParam', const AVLParam(), AVLParam.fromJson, (value) => value.toJson()),
    _case<BOLLParam>('BOLLParam', const BOLLParam(), BOLLParam.fromJson, (value) => value.toJson()),
    _case<CCIParam>('CCIParam', const CCIParam(lines: []), CCIParam.fromJson, (value) => value.toJson()),
    _case<EmaParam>('EmaParam', const EmaParam(), EmaParam.fromJson, (value) => value.toJson()),
    _case<KDJParam>('KDJParam', const KDJParam(), KDJParam.fromJson, (value) => value.toJson()),
    _case<MACDParam>('MACDParam', const MACDParam(s: 12, l: 26, m: 9), MACDParam.fromJson, (value) => value.toJson()),
    _case<MaParam>('MaParam', const MaParam(), MaParam.fromJson, (value) => value.toJson()),
    _case<OBVParam>('OBVParam', const OBVParam(), OBVParam.fromJson, (value) => value.toJson()),
    _case<RsiParam>('RsiParam', const RsiParam(lines: []), RsiParam.fromJson, (value) => value.toJson()),
    _case<SARParam>('SARParam', const SARParam(), SARParam.fromJson, (value) => value.toJson()),
    _case<TradeMarkParam>('TradeMarkParam', const TradeMarkParam(), TradeMarkParam.fromJson, (value) => value.toJson()),
    _case<VolMaParam>('VolMaParam', const VolMaParam(lines: []), VolMaParam.fromJson, (value) => value.toJson()),
    _case<VolumeParam>('VolumeParam', const VolumeParam(), VolumeParam.fromJson, (value) => value.toJson()),
  ];
}

_JsonRoundTripCase<T> _case<T>(
  String name,
  T value,
  T Function(Map<String, dynamic> json) fromJson,
  Map<String, dynamic> Function(T value) toJson,
) {
  return _JsonRoundTripCase<T>(
    name: name,
    value: value,
    fromJson: fromJson,
    toJson: toJson,
  );
}

final class _JsonRoundTripCase<T> {
  const _JsonRoundTripCase({
    required this.name,
    required this.value,
    required this.fromJson,
    required this.toJson,
  });

  final String name;
  final T value;
  final T Function(Map<String, dynamic> json) fromJson;
  final Map<String, dynamic> Function(T value) toJson;

  void expectRoundTrip() {
    final json = _canonicalJson(toJson(value));
    final restored = fromJson(Map<String, dynamic>.from(json as Map));
    expect(_canonicalJson(toJson(restored)), json);
  }
}

Object? _canonicalJson(Object? value) => jsonDecode(jsonEncode(value));
