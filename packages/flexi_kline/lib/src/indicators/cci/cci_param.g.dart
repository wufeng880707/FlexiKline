// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cci_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CCILineConfigCWProxy {
  CCILineConfig id(String id);

  CCILineConfig enabled(bool enabled);

  CCILineConfig period(int period);

  CCILineConfig color(Color color);

  CCILineConfig width(double width);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCILineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCILineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  CCILineConfig call({
    String id,
    bool enabled,
    int period,
    Color color,
    double width,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCCILineConfig.copyWith(...)` or call `instanceOfCCILineConfig.copyWith.fieldName(value)` for a single field.
class _$CCILineConfigCWProxyImpl implements _$CCILineConfigCWProxy {
  const _$CCILineConfigCWProxyImpl(this._value);

  final CCILineConfig _value;

  @override
  CCILineConfig id(String id) => call(id: id);

  @override
  CCILineConfig enabled(bool enabled) => call(enabled: enabled);

  @override
  CCILineConfig period(int period) => call(period: period);

  @override
  CCILineConfig color(Color color) => call(color: color);

  @override
  CCILineConfig width(double width) => call(width: width);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCILineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCILineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  CCILineConfig call({
    Object? id = const $CopyWithPlaceholder(),
    Object? enabled = const $CopyWithPlaceholder(),
    Object? period = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? width = const $CopyWithPlaceholder(),
  }) {
    return CCILineConfig(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      enabled: enabled == const $CopyWithPlaceholder() || enabled == null
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool,
      period: period == const $CopyWithPlaceholder() || period == null
          ? _value.period
          // ignore: cast_nullable_to_non_nullable
          : period as int,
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

extension $CCILineConfigCopyWith on CCILineConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCCILineConfig.copyWith(...)` or `instanceOfCCILineConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CCILineConfigCWProxy get copyWith => _$CCILineConfigCWProxyImpl(this);
}

abstract class _$CCIReferenceConfigCWProxy {
  CCIReferenceConfig enabled(bool enabled);

  CCIReferenceConfig overbought(double overbought);

  CCIReferenceConfig oversold(double oversold);

  CCIReferenceConfig lineWidth(double lineWidth);

  CCIReferenceConfig color(Color color);

  CCIReferenceConfig dashWidth(double dashWidth);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIReferenceConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIReferenceConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIReferenceConfig call({
    bool enabled,
    double overbought,
    double oversold,
    double lineWidth,
    Color color,
    double dashWidth,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCCIReferenceConfig.copyWith(...)` or call `instanceOfCCIReferenceConfig.copyWith.fieldName(value)` for a single field.
class _$CCIReferenceConfigCWProxyImpl implements _$CCIReferenceConfigCWProxy {
  const _$CCIReferenceConfigCWProxyImpl(this._value);

  final CCIReferenceConfig _value;

  @override
  CCIReferenceConfig enabled(bool enabled) => call(enabled: enabled);

  @override
  CCIReferenceConfig overbought(double overbought) =>
      call(overbought: overbought);

  @override
  CCIReferenceConfig oversold(double oversold) => call(oversold: oversold);

  @override
  CCIReferenceConfig lineWidth(double lineWidth) => call(lineWidth: lineWidth);

  @override
  CCIReferenceConfig color(Color color) => call(color: color);

  @override
  CCIReferenceConfig dashWidth(double dashWidth) => call(dashWidth: dashWidth);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIReferenceConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIReferenceConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIReferenceConfig call({
    Object? enabled = const $CopyWithPlaceholder(),
    Object? overbought = const $CopyWithPlaceholder(),
    Object? oversold = const $CopyWithPlaceholder(),
    Object? lineWidth = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? dashWidth = const $CopyWithPlaceholder(),
  }) {
    return CCIReferenceConfig(
      enabled: enabled == const $CopyWithPlaceholder() || enabled == null
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool,
      overbought:
          overbought == const $CopyWithPlaceholder() || overbought == null
          ? _value.overbought
          // ignore: cast_nullable_to_non_nullable
          : overbought as double,
      oversold: oversold == const $CopyWithPlaceholder() || oversold == null
          ? _value.oversold
          // ignore: cast_nullable_to_non_nullable
          : oversold as double,
      lineWidth: lineWidth == const $CopyWithPlaceholder() || lineWidth == null
          ? _value.lineWidth
          // ignore: cast_nullable_to_non_nullable
          : lineWidth as double,
      color: color == const $CopyWithPlaceholder() || color == null
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as Color,
      dashWidth: dashWidth == const $CopyWithPlaceholder() || dashWidth == null
          ? _value.dashWidth
          // ignore: cast_nullable_to_non_nullable
          : dashWidth as double,
    );
  }
}

extension $CCIReferenceConfigCopyWith on CCIReferenceConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCCIReferenceConfig.copyWith(...)` or `instanceOfCCIReferenceConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CCIReferenceConfigCWProxy get copyWith =>
      _$CCIReferenceConfigCWProxyImpl(this);
}

abstract class _$CCIDisplayConfigCWProxy {
  CCIDisplayConfig pointRadius(double pointRadius);

  CCIDisplayConfig precision(int precision);

  CCIDisplayConfig showPeriodInTips(bool showPeriodInTips);

  CCIDisplayConfig showReferenceValue(bool showReferenceValue);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIDisplayConfig call({
    double pointRadius,
    int precision,
    bool showPeriodInTips,
    bool showReferenceValue,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCCIDisplayConfig.copyWith(...)` or call `instanceOfCCIDisplayConfig.copyWith.fieldName(value)` for a single field.
class _$CCIDisplayConfigCWProxyImpl implements _$CCIDisplayConfigCWProxy {
  const _$CCIDisplayConfigCWProxyImpl(this._value);

  final CCIDisplayConfig _value;

  @override
  CCIDisplayConfig pointRadius(double pointRadius) =>
      call(pointRadius: pointRadius);

  @override
  CCIDisplayConfig precision(int precision) => call(precision: precision);

  @override
  CCIDisplayConfig showPeriodInTips(bool showPeriodInTips) =>
      call(showPeriodInTips: showPeriodInTips);

  @override
  CCIDisplayConfig showReferenceValue(bool showReferenceValue) =>
      call(showReferenceValue: showReferenceValue);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIDisplayConfig call({
    Object? pointRadius = const $CopyWithPlaceholder(),
    Object? precision = const $CopyWithPlaceholder(),
    Object? showPeriodInTips = const $CopyWithPlaceholder(),
    Object? showReferenceValue = const $CopyWithPlaceholder(),
  }) {
    return CCIDisplayConfig(
      pointRadius:
          pointRadius == const $CopyWithPlaceholder() || pointRadius == null
          ? _value.pointRadius
          // ignore: cast_nullable_to_non_nullable
          : pointRadius as double,
      precision: precision == const $CopyWithPlaceholder() || precision == null
          ? _value.precision
          // ignore: cast_nullable_to_non_nullable
          : precision as int,
      showPeriodInTips:
          showPeriodInTips == const $CopyWithPlaceholder() ||
              showPeriodInTips == null
          ? _value.showPeriodInTips
          // ignore: cast_nullable_to_non_nullable
          : showPeriodInTips as bool,
      showReferenceValue:
          showReferenceValue == const $CopyWithPlaceholder() ||
              showReferenceValue == null
          ? _value.showReferenceValue
          // ignore: cast_nullable_to_non_nullable
          : showReferenceValue as bool,
    );
  }
}

extension $CCIDisplayConfigCopyWith on CCIDisplayConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCCIDisplayConfig.copyWith(...)` or `instanceOfCCIDisplayConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CCIDisplayConfigCWProxy get copyWith => _$CCIDisplayConfigCWProxyImpl(this);
}

abstract class _$CCIParamCWProxy {
  CCIParam maxLines(int maxLines);

  CCIParam lines(List<CCILineConfig> lines);

  CCIParam reference(CCIReferenceConfig reference);

  CCIParam display(CCIDisplayConfig display);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIParam(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIParam call({
    int maxLines,
    List<CCILineConfig> lines,
    CCIReferenceConfig reference,
    CCIDisplayConfig display,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCCIParam.copyWith(...)` or call `instanceOfCCIParam.copyWith.fieldName(value)` for a single field.
class _$CCIParamCWProxyImpl implements _$CCIParamCWProxy {
  const _$CCIParamCWProxyImpl(this._value);

  final CCIParam _value;

  @override
  CCIParam maxLines(int maxLines) => call(maxLines: maxLines);

  @override
  CCIParam lines(List<CCILineConfig> lines) => call(lines: lines);

  @override
  CCIParam reference(CCIReferenceConfig reference) =>
      call(reference: reference);

  @override
  CCIParam display(CCIDisplayConfig display) => call(display: display);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIParam(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIParam call({
    Object? maxLines = const $CopyWithPlaceholder(),
    Object? lines = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? display = const $CopyWithPlaceholder(),
  }) {
    return CCIParam(
      maxLines: maxLines == const $CopyWithPlaceholder() || maxLines == null
          ? _value.maxLines
          // ignore: cast_nullable_to_non_nullable
          : maxLines as int,
      lines: lines == const $CopyWithPlaceholder() || lines == null
          ? _value.lines
          // ignore: cast_nullable_to_non_nullable
          : lines as List<CCILineConfig>,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as CCIReferenceConfig,
      display: display == const $CopyWithPlaceholder() || display == null
          ? _value.display
          // ignore: cast_nullable_to_non_nullable
          : display as CCIDisplayConfig,
    );
  }
}

extension $CCIParamCopyWith on CCIParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCCIParam.copyWith(...)` or `instanceOfCCIParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CCIParamCWProxy get copyWith => _$CCIParamCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CCILineConfig _$CCILineConfigFromJson(Map<String, dynamic> json) =>
    CCILineConfig(
      id: json['id'] as String,
      enabled: json['enabled'] as bool? ?? true,
      period: (json['period'] as num).toInt(),
      color: const ColorConverter().fromJson(json['color'] as String),
      width: (json['width'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$CCILineConfigToJson(CCILineConfig instance) =>
    <String, dynamic>{
      'id': instance.id,
      'enabled': instance.enabled,
      'period': instance.period,
      'color': const ColorConverter().toJson(instance.color),
      'width': instance.width,
    };

CCIReferenceConfig _$CCIReferenceConfigFromJson(Map<String, dynamic> json) =>
    CCIReferenceConfig(
      enabled: json['enabled'] as bool? ?? true,
      overbought: (json['overbought'] as num?)?.toDouble() ?? 100.0,
      oversold: (json['oversold'] as num?)?.toDouble() ?? -100.0,
      lineWidth: (json['lineWidth'] as num?)?.toDouble() ?? 0.5,
      color: json['color'] == null
          ? const Color(0x66666666)
          : const ColorConverter().fromJson(json['color'] as String),
      dashWidth: (json['dashWidth'] as num?)?.toDouble() ?? 2.0,
    );

Map<String, dynamic> _$CCIReferenceConfigToJson(CCIReferenceConfig instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'overbought': instance.overbought,
      'oversold': instance.oversold,
      'lineWidth': instance.lineWidth,
      'color': const ColorConverter().toJson(instance.color),
      'dashWidth': instance.dashWidth,
    };

CCIDisplayConfig _$CCIDisplayConfigFromJson(Map<String, dynamic> json) =>
    CCIDisplayConfig(
      pointRadius: (json['pointRadius'] as num?)?.toDouble() ?? 0.0,
      precision: (json['precision'] as num?)?.toInt() ?? 2,
      showPeriodInTips: json['showPeriodInTips'] as bool? ?? true,
      showReferenceValue: json['showReferenceValue'] as bool? ?? true,
    );

Map<String, dynamic> _$CCIDisplayConfigToJson(CCIDisplayConfig instance) =>
    <String, dynamic>{
      'pointRadius': instance.pointRadius,
      'precision': instance.precision,
      'showPeriodInTips': instance.showPeriodInTips,
      'showReferenceValue': instance.showReferenceValue,
    };

CCIParam _$CCIParamFromJson(Map<String, dynamic> json) => CCIParam(
  maxLines: (json['maxLines'] as num?)?.toInt() ?? 10,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => CCILineConfig.fromJson(e as Map<String, dynamic>))
      .toList(),
  reference: json['reference'] == null
      ? const CCIReferenceConfig()
      : CCIReferenceConfig.fromJson(json['reference'] as Map<String, dynamic>),
  display: json['display'] == null
      ? const CCIDisplayConfig()
      : CCIDisplayConfig.fromJson(json['display'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CCIParamToJson(CCIParam instance) => <String, dynamic>{
  'maxLines': instance.maxLines,
  'lines': instance.lines.map((e) => e.toJson()).toList(),
  'reference': instance.reference.toJson(),
  'display': instance.display.toJson(),
};
