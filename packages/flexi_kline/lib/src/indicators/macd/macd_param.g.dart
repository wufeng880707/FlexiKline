// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'macd_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MACDParamCWProxy {
  MACDParam s(int s);

  MACDParam l(int l);

  MACDParam m(int m);

  MACDParam difLine(MACDLineConfig difLine);

  MACDParam deaLine(MACDLineConfig deaLine);

  MACDParam histogramEnabled(bool histogramEnabled);

  MACDParam bullishIncreasing(MACDHistogramState bullishIncreasing);

  MACDParam bullishDecreasing(MACDHistogramState bullishDecreasing);

  MACDParam bearishIncreasing(MACDHistogramState bearishIncreasing);

  MACDParam bearishDecreasing(MACDHistogramState bearishDecreasing);

  MACDParam precision(int precision);

  MACDParam showZeroLine(bool showZeroLine);

  MACDParam zeroLineColor(Color zeroLineColor);

  MACDParam zeroLineWidth(double zeroLineWidth);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MACDParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MACDParam(...).copyWith(id: 12, name: "My name")
  /// ```
  MACDParam call({
    int s,
    int l,
    int m,
    MACDLineConfig difLine,
    MACDLineConfig deaLine,
    bool histogramEnabled,
    MACDHistogramState bullishIncreasing,
    MACDHistogramState bullishDecreasing,
    MACDHistogramState bearishIncreasing,
    MACDHistogramState bearishDecreasing,
    int precision,
    bool showZeroLine,
    Color zeroLineColor,
    double zeroLineWidth,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMACDParam.copyWith(...)` or call `instanceOfMACDParam.copyWith.fieldName(value)` for a single field.
class _$MACDParamCWProxyImpl implements _$MACDParamCWProxy {
  const _$MACDParamCWProxyImpl(this._value);

  final MACDParam _value;

  @override
  MACDParam s(int s) => call(s: s);

  @override
  MACDParam l(int l) => call(l: l);

  @override
  MACDParam m(int m) => call(m: m);

  @override
  MACDParam difLine(MACDLineConfig difLine) => call(difLine: difLine);

  @override
  MACDParam deaLine(MACDLineConfig deaLine) => call(deaLine: deaLine);

  @override
  MACDParam histogramEnabled(bool histogramEnabled) =>
      call(histogramEnabled: histogramEnabled);

  @override
  MACDParam bullishIncreasing(MACDHistogramState bullishIncreasing) =>
      call(bullishIncreasing: bullishIncreasing);

  @override
  MACDParam bullishDecreasing(MACDHistogramState bullishDecreasing) =>
      call(bullishDecreasing: bullishDecreasing);

  @override
  MACDParam bearishIncreasing(MACDHistogramState bearishIncreasing) =>
      call(bearishIncreasing: bearishIncreasing);

  @override
  MACDParam bearishDecreasing(MACDHistogramState bearishDecreasing) =>
      call(bearishDecreasing: bearishDecreasing);

  @override
  MACDParam precision(int precision) => call(precision: precision);

  @override
  MACDParam showZeroLine(bool showZeroLine) => call(showZeroLine: showZeroLine);

  @override
  MACDParam zeroLineColor(Color zeroLineColor) =>
      call(zeroLineColor: zeroLineColor);

  @override
  MACDParam zeroLineWidth(double zeroLineWidth) =>
      call(zeroLineWidth: zeroLineWidth);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MACDParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MACDParam(...).copyWith(id: 12, name: "My name")
  /// ```
  MACDParam call({
    Object? s = const $CopyWithPlaceholder(),
    Object? l = const $CopyWithPlaceholder(),
    Object? m = const $CopyWithPlaceholder(),
    Object? difLine = const $CopyWithPlaceholder(),
    Object? deaLine = const $CopyWithPlaceholder(),
    Object? histogramEnabled = const $CopyWithPlaceholder(),
    Object? bullishIncreasing = const $CopyWithPlaceholder(),
    Object? bullishDecreasing = const $CopyWithPlaceholder(),
    Object? bearishIncreasing = const $CopyWithPlaceholder(),
    Object? bearishDecreasing = const $CopyWithPlaceholder(),
    Object? precision = const $CopyWithPlaceholder(),
    Object? showZeroLine = const $CopyWithPlaceholder(),
    Object? zeroLineColor = const $CopyWithPlaceholder(),
    Object? zeroLineWidth = const $CopyWithPlaceholder(),
  }) {
    return MACDParam(
      s: s == const $CopyWithPlaceholder() || s == null
          ? _value.s
          // ignore: cast_nullable_to_non_nullable
          : s as int,
      l: l == const $CopyWithPlaceholder() || l == null
          ? _value.l
          // ignore: cast_nullable_to_non_nullable
          : l as int,
      m: m == const $CopyWithPlaceholder() || m == null
          ? _value.m
          // ignore: cast_nullable_to_non_nullable
          : m as int,
      difLine: difLine == const $CopyWithPlaceholder() || difLine == null
          ? _value.difLine
          // ignore: cast_nullable_to_non_nullable
          : difLine as MACDLineConfig,
      deaLine: deaLine == const $CopyWithPlaceholder() || deaLine == null
          ? _value.deaLine
          // ignore: cast_nullable_to_non_nullable
          : deaLine as MACDLineConfig,
      histogramEnabled:
          histogramEnabled == const $CopyWithPlaceholder() ||
              histogramEnabled == null
          ? _value.histogramEnabled
          // ignore: cast_nullable_to_non_nullable
          : histogramEnabled as bool,
      bullishIncreasing:
          bullishIncreasing == const $CopyWithPlaceholder() ||
              bullishIncreasing == null
          ? _value.bullishIncreasing
          // ignore: cast_nullable_to_non_nullable
          : bullishIncreasing as MACDHistogramState,
      bullishDecreasing:
          bullishDecreasing == const $CopyWithPlaceholder() ||
              bullishDecreasing == null
          ? _value.bullishDecreasing
          // ignore: cast_nullable_to_non_nullable
          : bullishDecreasing as MACDHistogramState,
      bearishIncreasing:
          bearishIncreasing == const $CopyWithPlaceholder() ||
              bearishIncreasing == null
          ? _value.bearishIncreasing
          // ignore: cast_nullable_to_non_nullable
          : bearishIncreasing as MACDHistogramState,
      bearishDecreasing:
          bearishDecreasing == const $CopyWithPlaceholder() ||
              bearishDecreasing == null
          ? _value.bearishDecreasing
          // ignore: cast_nullable_to_non_nullable
          : bearishDecreasing as MACDHistogramState,
      precision: precision == const $CopyWithPlaceholder() || precision == null
          ? _value.precision
          // ignore: cast_nullable_to_non_nullable
          : precision as int,
      showZeroLine:
          showZeroLine == const $CopyWithPlaceholder() || showZeroLine == null
          ? _value.showZeroLine
          // ignore: cast_nullable_to_non_nullable
          : showZeroLine as bool,
      zeroLineColor:
          zeroLineColor == const $CopyWithPlaceholder() || zeroLineColor == null
          ? _value.zeroLineColor
          // ignore: cast_nullable_to_non_nullable
          : zeroLineColor as Color,
      zeroLineWidth:
          zeroLineWidth == const $CopyWithPlaceholder() || zeroLineWidth == null
          ? _value.zeroLineWidth
          // ignore: cast_nullable_to_non_nullable
          : zeroLineWidth as double,
    );
  }
}

extension $MACDParamCopyWith on MACDParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMACDParam.copyWith(...)` or `instanceOfMACDParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MACDParamCWProxy get copyWith => _$MACDParamCWProxyImpl(this);
}

abstract class _$MACDLineConfigCWProxy {
  MACDLineConfig enabled(bool enabled);

  MACDLineConfig color(Color color);

  MACDLineConfig width(double width);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MACDLineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MACDLineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  MACDLineConfig call({bool enabled, Color color, double width});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMACDLineConfig.copyWith(...)` or call `instanceOfMACDLineConfig.copyWith.fieldName(value)` for a single field.
class _$MACDLineConfigCWProxyImpl implements _$MACDLineConfigCWProxy {
  const _$MACDLineConfigCWProxyImpl(this._value);

  final MACDLineConfig _value;

  @override
  MACDLineConfig enabled(bool enabled) => call(enabled: enabled);

  @override
  MACDLineConfig color(Color color) => call(color: color);

  @override
  MACDLineConfig width(double width) => call(width: width);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MACDLineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MACDLineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  MACDLineConfig call({
    Object? enabled = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? width = const $CopyWithPlaceholder(),
  }) {
    return MACDLineConfig(
      enabled: enabled == const $CopyWithPlaceholder() || enabled == null
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool,
      color: color == const $CopyWithPlaceholder() || color == null
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as Color,
      width: width == const $CopyWithPlaceholder() || width == null
          ? _value.width
          // ignore: cast_nullable_to_non_nullable
          : width as double,
    );
  }
}

extension $MACDLineConfigCopyWith on MACDLineConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMACDLineConfig.copyWith(...)` or `instanceOfMACDLineConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MACDLineConfigCWProxy get copyWith => _$MACDLineConfigCWProxyImpl(this);
}

abstract class _$MACDHistogramStateCWProxy {
  MACDHistogramState color(Color color);

  MACDHistogramState style(HistogramStyle style);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MACDHistogramState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MACDHistogramState(...).copyWith(id: 12, name: "My name")
  /// ```
  MACDHistogramState call({Color color, HistogramStyle style});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMACDHistogramState.copyWith(...)` or call `instanceOfMACDHistogramState.copyWith.fieldName(value)` for a single field.
class _$MACDHistogramStateCWProxyImpl implements _$MACDHistogramStateCWProxy {
  const _$MACDHistogramStateCWProxyImpl(this._value);

  final MACDHistogramState _value;

  @override
  MACDHistogramState color(Color color) => call(color: color);

  @override
  MACDHistogramState style(HistogramStyle style) => call(style: style);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MACDHistogramState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MACDHistogramState(...).copyWith(id: 12, name: "My name")
  /// ```
  MACDHistogramState call({
    Object? color = const $CopyWithPlaceholder(),
    Object? style = const $CopyWithPlaceholder(),
  }) {
    return MACDHistogramState(
      color: color == const $CopyWithPlaceholder() || color == null
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as Color,
      style: style == const $CopyWithPlaceholder() || style == null
          ? _value.style
          // ignore: cast_nullable_to_non_nullable
          : style as HistogramStyle,
    );
  }
}

extension $MACDHistogramStateCopyWith on MACDHistogramState {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMACDHistogramState.copyWith(...)` or `instanceOfMACDHistogramState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MACDHistogramStateCWProxy get copyWith =>
      _$MACDHistogramStateCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MACDParam _$MACDParamFromJson(Map<String, dynamic> json) => MACDParam(
  s: (json['s'] as num).toInt(),
  l: (json['l'] as num).toInt(),
  m: (json['m'] as num).toInt(),
  difLine: json['difLine'] == null
      ? const MACDLineConfig(color: Color(0xffffff00))
      : MACDLineConfig.fromJson(json['difLine'] as Map<String, dynamic>),
  deaLine: json['deaLine'] == null
      ? const MACDLineConfig(color: Color(0xff9c27b0))
      : MACDLineConfig.fromJson(json['deaLine'] as Map<String, dynamic>),
  histogramEnabled: json['histogramEnabled'] as bool? ?? true,
  bullishIncreasing: json['bullishIncreasing'] == null
      ? const MACDHistogramState(
          color: Color(0xff4caf50),
          style: HistogramStyle.hollow,
        )
      : MACDHistogramState.fromJson(
          json['bullishIncreasing'] as Map<String, dynamic>,
        ),
  bullishDecreasing: json['bullishDecreasing'] == null
      ? const MACDHistogramState(
          color: Color(0xff4caf50),
          style: HistogramStyle.solid,
        )
      : MACDHistogramState.fromJson(
          json['bullishDecreasing'] as Map<String, dynamic>,
        ),
  bearishIncreasing: json['bearishIncreasing'] == null
      ? const MACDHistogramState(
          color: Color(0xfff44336),
          style: HistogramStyle.hollow,
        )
      : MACDHistogramState.fromJson(
          json['bearishIncreasing'] as Map<String, dynamic>,
        ),
  bearishDecreasing: json['bearishDecreasing'] == null
      ? const MACDHistogramState(
          color: Color(0xfff44336),
          style: HistogramStyle.solid,
        )
      : MACDHistogramState.fromJson(
          json['bearishDecreasing'] as Map<String, dynamic>,
        ),
  precision: (json['precision'] as num?)?.toInt() ?? 2,
  showZeroLine: json['showZeroLine'] as bool? ?? true,
  zeroLineColor: json['zeroLineColor'] == null
      ? const Color(0xff666666)
      : const ColorConverter().fromJson(json['zeroLineColor'] as String),
  zeroLineWidth: (json['zeroLineWidth'] as num?)?.toDouble() ?? 0.5,
);

Map<String, dynamic> _$MACDParamToJson(MACDParam instance) => <String, dynamic>{
  's': instance.s,
  'l': instance.l,
  'm': instance.m,
  'difLine': instance.difLine.toJson(),
  'deaLine': instance.deaLine.toJson(),
  'histogramEnabled': instance.histogramEnabled,
  'bullishIncreasing': instance.bullishIncreasing.toJson(),
  'bullishDecreasing': instance.bullishDecreasing.toJson(),
  'bearishIncreasing': instance.bearishIncreasing.toJson(),
  'bearishDecreasing': instance.bearishDecreasing.toJson(),
  'precision': instance.precision,
  'showZeroLine': instance.showZeroLine,
  'zeroLineColor': const ColorConverter().toJson(instance.zeroLineColor),
  'zeroLineWidth': instance.zeroLineWidth,
};

MACDLineConfig _$MACDLineConfigFromJson(Map<String, dynamic> json) =>
    MACDLineConfig(
      enabled: json['enabled'] as bool? ?? true,
      color: json['color'] == null
          ? const Color(0xff2196f3)
          : const ColorConverter().fromJson(json['color'] as String),
      width: (json['width'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$MACDLineConfigToJson(MACDLineConfig instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'color': const ColorConverter().toJson(instance.color),
      'width': instance.width,
    };

MACDHistogramState _$MACDHistogramStateFromJson(Map<String, dynamic> json) =>
    MACDHistogramState(
      color: json['color'] == null
          ? const Color(0xff4caf50)
          : const ColorConverter().fromJson(json['color'] as String),
      style:
          $enumDecodeNullable(_$HistogramStyleEnumMap, json['style']) ??
          HistogramStyle.solid,
    );

Map<String, dynamic> _$MACDHistogramStateToJson(MACDHistogramState instance) =>
    <String, dynamic>{
      'color': const ColorConverter().toJson(instance.color),
      'style': _$HistogramStyleEnumMap[instance.style]!,
    };

const _$HistogramStyleEnumMap = {
  HistogramStyle.hollow: 'hollow',
  HistogramStyle.solid: 'solid',
};
