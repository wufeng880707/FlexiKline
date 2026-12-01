// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kdj_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$KDJParamCWProxy {
  KDJParam calculation(KDJCalculationConfig calculation);

  KDJParam lines(KDJLinesConfig lines);

  KDJParam display(KDJDisplayConfig display);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJParam(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJParam call({
    KDJCalculationConfig calculation,
    KDJLinesConfig lines,
    KDJDisplayConfig display,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfKDJParam.copyWith(...)` or call `instanceOfKDJParam.copyWith.fieldName(value)` for a single field.
class _$KDJParamCWProxyImpl implements _$KDJParamCWProxy {
  const _$KDJParamCWProxyImpl(this._value);

  final KDJParam _value;

  @override
  KDJParam calculation(KDJCalculationConfig calculation) =>
      call(calculation: calculation);

  @override
  KDJParam lines(KDJLinesConfig lines) => call(lines: lines);

  @override
  KDJParam display(KDJDisplayConfig display) => call(display: display);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJParam(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJParam call({
    Object? calculation = const $CopyWithPlaceholder(),
    Object? lines = const $CopyWithPlaceholder(),
    Object? display = const $CopyWithPlaceholder(),
  }) {
    return KDJParam(
      calculation:
          calculation == const $CopyWithPlaceholder() || calculation == null
          ? _value.calculation
          // ignore: cast_nullable_to_non_nullable
          : calculation as KDJCalculationConfig,
      lines: lines == const $CopyWithPlaceholder() || lines == null
          ? _value.lines
          // ignore: cast_nullable_to_non_nullable
          : lines as KDJLinesConfig,
      display: display == const $CopyWithPlaceholder() || display == null
          ? _value.display
          // ignore: cast_nullable_to_non_nullable
          : display as KDJDisplayConfig,
    );
  }
}

extension $KDJParamCopyWith on KDJParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfKDJParam.copyWith(...)` or `instanceOfKDJParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KDJParamCWProxy get copyWith => _$KDJParamCWProxyImpl(this);
}

abstract class _$KDJCalculationConfigCWProxy {
  KDJCalculationConfig kPeriod(int kPeriod);

  KDJCalculationConfig dPeriod(int dPeriod);

  KDJCalculationConfig jPeriod(int jPeriod);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJCalculationConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJCalculationConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJCalculationConfig call({int kPeriod, int dPeriod, int jPeriod});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfKDJCalculationConfig.copyWith(...)` or call `instanceOfKDJCalculationConfig.copyWith.fieldName(value)` for a single field.
class _$KDJCalculationConfigCWProxyImpl
    implements _$KDJCalculationConfigCWProxy {
  const _$KDJCalculationConfigCWProxyImpl(this._value);

  final KDJCalculationConfig _value;

  @override
  KDJCalculationConfig kPeriod(int kPeriod) => call(kPeriod: kPeriod);

  @override
  KDJCalculationConfig dPeriod(int dPeriod) => call(dPeriod: dPeriod);

  @override
  KDJCalculationConfig jPeriod(int jPeriod) => call(jPeriod: jPeriod);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJCalculationConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJCalculationConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJCalculationConfig call({
    Object? kPeriod = const $CopyWithPlaceholder(),
    Object? dPeriod = const $CopyWithPlaceholder(),
    Object? jPeriod = const $CopyWithPlaceholder(),
  }) {
    return KDJCalculationConfig(
      kPeriod: kPeriod == const $CopyWithPlaceholder() || kPeriod == null
          ? _value.kPeriod
          // ignore: cast_nullable_to_non_nullable
          : kPeriod as int,
      dPeriod: dPeriod == const $CopyWithPlaceholder() || dPeriod == null
          ? _value.dPeriod
          // ignore: cast_nullable_to_non_nullable
          : dPeriod as int,
      jPeriod: jPeriod == const $CopyWithPlaceholder() || jPeriod == null
          ? _value.jPeriod
          // ignore: cast_nullable_to_non_nullable
          : jPeriod as int,
    );
  }
}

extension $KDJCalculationConfigCopyWith on KDJCalculationConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfKDJCalculationConfig.copyWith(...)` or `instanceOfKDJCalculationConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KDJCalculationConfigCWProxy get copyWith =>
      _$KDJCalculationConfigCWProxyImpl(this);
}

abstract class _$KDJLineConfigCWProxy {
  KDJLineConfig enabled(bool enabled);

  KDJLineConfig color(Color color);

  KDJLineConfig width(double width);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJLineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJLineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJLineConfig call({bool enabled, Color color, double width});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfKDJLineConfig.copyWith(...)` or call `instanceOfKDJLineConfig.copyWith.fieldName(value)` for a single field.
class _$KDJLineConfigCWProxyImpl implements _$KDJLineConfigCWProxy {
  const _$KDJLineConfigCWProxyImpl(this._value);

  final KDJLineConfig _value;

  @override
  KDJLineConfig enabled(bool enabled) => call(enabled: enabled);

  @override
  KDJLineConfig color(Color color) => call(color: color);

  @override
  KDJLineConfig width(double width) => call(width: width);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJLineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJLineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJLineConfig call({
    Object? enabled = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? width = const $CopyWithPlaceholder(),
  }) {
    return KDJLineConfig(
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

extension $KDJLineConfigCopyWith on KDJLineConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfKDJLineConfig.copyWith(...)` or `instanceOfKDJLineConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KDJLineConfigCWProxy get copyWith => _$KDJLineConfigCWProxyImpl(this);
}

abstract class _$KDJLinesConfigCWProxy {
  KDJLinesConfig k(KDJLineConfig k);

  KDJLinesConfig d(KDJLineConfig d);

  KDJLinesConfig j(KDJLineConfig j);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJLinesConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJLinesConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJLinesConfig call({KDJLineConfig k, KDJLineConfig d, KDJLineConfig j});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfKDJLinesConfig.copyWith(...)` or call `instanceOfKDJLinesConfig.copyWith.fieldName(value)` for a single field.
class _$KDJLinesConfigCWProxyImpl implements _$KDJLinesConfigCWProxy {
  const _$KDJLinesConfigCWProxyImpl(this._value);

  final KDJLinesConfig _value;

  @override
  KDJLinesConfig k(KDJLineConfig k) => call(k: k);

  @override
  KDJLinesConfig d(KDJLineConfig d) => call(d: d);

  @override
  KDJLinesConfig j(KDJLineConfig j) => call(j: j);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJLinesConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJLinesConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJLinesConfig call({
    Object? k = const $CopyWithPlaceholder(),
    Object? d = const $CopyWithPlaceholder(),
    Object? j = const $CopyWithPlaceholder(),
  }) {
    return KDJLinesConfig(
      k: k == const $CopyWithPlaceholder() || k == null
          ? _value.k
          // ignore: cast_nullable_to_non_nullable
          : k as KDJLineConfig,
      d: d == const $CopyWithPlaceholder() || d == null
          ? _value.d
          // ignore: cast_nullable_to_non_nullable
          : d as KDJLineConfig,
      j: j == const $CopyWithPlaceholder() || j == null
          ? _value.j
          // ignore: cast_nullable_to_non_nullable
          : j as KDJLineConfig,
    );
  }
}

extension $KDJLinesConfigCopyWith on KDJLinesConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfKDJLinesConfig.copyWith(...)` or `instanceOfKDJLinesConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KDJLinesConfigCWProxy get copyWith => _$KDJLinesConfigCWProxyImpl(this);
}

abstract class _$KDJDisplayConfigCWProxy {
  KDJDisplayConfig pointRadius(double pointRadius);

  KDJDisplayConfig showCrossPoint(bool showCrossPoint);

  KDJDisplayConfig precision(int precision);

  KDJDisplayConfig showPeriodInTips(bool showPeriodInTips);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJDisplayConfig call({
    double pointRadius,
    bool showCrossPoint,
    int precision,
    bool showPeriodInTips,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfKDJDisplayConfig.copyWith(...)` or call `instanceOfKDJDisplayConfig.copyWith.fieldName(value)` for a single field.
class _$KDJDisplayConfigCWProxyImpl implements _$KDJDisplayConfigCWProxy {
  const _$KDJDisplayConfigCWProxyImpl(this._value);

  final KDJDisplayConfig _value;

  @override
  KDJDisplayConfig pointRadius(double pointRadius) =>
      call(pointRadius: pointRadius);

  @override
  KDJDisplayConfig showCrossPoint(bool showCrossPoint) =>
      call(showCrossPoint: showCrossPoint);

  @override
  KDJDisplayConfig precision(int precision) => call(precision: precision);

  @override
  KDJDisplayConfig showPeriodInTips(bool showPeriodInTips) =>
      call(showPeriodInTips: showPeriodInTips);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJDisplayConfig call({
    Object? pointRadius = const $CopyWithPlaceholder(),
    Object? showCrossPoint = const $CopyWithPlaceholder(),
    Object? precision = const $CopyWithPlaceholder(),
    Object? showPeriodInTips = const $CopyWithPlaceholder(),
  }) {
    return KDJDisplayConfig(
      pointRadius:
          pointRadius == const $CopyWithPlaceholder() || pointRadius == null
          ? _value.pointRadius
          // ignore: cast_nullable_to_non_nullable
          : pointRadius as double,
      showCrossPoint:
          showCrossPoint == const $CopyWithPlaceholder() ||
              showCrossPoint == null
          ? _value.showCrossPoint
          // ignore: cast_nullable_to_non_nullable
          : showCrossPoint as bool,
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
    );
  }
}

extension $KDJDisplayConfigCopyWith on KDJDisplayConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfKDJDisplayConfig.copyWith(...)` or `instanceOfKDJDisplayConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KDJDisplayConfigCWProxy get copyWith => _$KDJDisplayConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KDJParam _$KDJParamFromJson(Map<String, dynamic> json) => KDJParam(
  calculation: json['calculation'] == null
      ? const KDJCalculationConfig()
      : KDJCalculationConfig.fromJson(
          json['calculation'] as Map<String, dynamic>,
        ),
  lines: json['lines'] == null
      ? const KDJLinesConfig()
      : KDJLinesConfig.fromJson(json['lines'] as Map<String, dynamic>),
  display: json['display'] == null
      ? const KDJDisplayConfig()
      : KDJDisplayConfig.fromJson(json['display'] as Map<String, dynamic>),
);

Map<String, dynamic> _$KDJParamToJson(KDJParam instance) => <String, dynamic>{
  'calculation': instance.calculation.toJson(),
  'lines': instance.lines.toJson(),
  'display': instance.display.toJson(),
};

KDJCalculationConfig _$KDJCalculationConfigFromJson(
  Map<String, dynamic> json,
) => KDJCalculationConfig(
  kPeriod: (json['kPeriod'] as num?)?.toInt() ?? 9,
  dPeriod: (json['dPeriod'] as num?)?.toInt() ?? 3,
  jPeriod: (json['jPeriod'] as num?)?.toInt() ?? 3,
);

Map<String, dynamic> _$KDJCalculationConfigToJson(
  KDJCalculationConfig instance,
) => <String, dynamic>{
  'kPeriod': instance.kPeriod,
  'dPeriod': instance.dPeriod,
  'jPeriod': instance.jPeriod,
};

KDJLineConfig _$KDJLineConfigFromJson(Map<String, dynamic> json) =>
    KDJLineConfig(
      enabled: json['enabled'] as bool? ?? true,
      color: json['color'] == null
          ? const Color(0xff2196f3)
          : const ColorConverter().fromJson(json['color'] as String),
      width: (json['width'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$KDJLineConfigToJson(KDJLineConfig instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'color': const ColorConverter().toJson(instance.color),
      'width': instance.width,
    };

KDJLinesConfig _$KDJLinesConfigFromJson(Map<String, dynamic> json) =>
    KDJLinesConfig(
      k: json['k'] == null
          ? const KDJLineConfig(color: Color(0xffffff00))
          : KDJLineConfig.fromJson(json['k'] as Map<String, dynamic>),
      d: json['d'] == null
          ? const KDJLineConfig(color: Color(0xffff69b4))
          : KDJLineConfig.fromJson(json['d'] as Map<String, dynamic>),
      j: json['j'] == null
          ? const KDJLineConfig(color: Color(0xff9c27b0))
          : KDJLineConfig.fromJson(json['j'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KDJLinesConfigToJson(KDJLinesConfig instance) =>
    <String, dynamic>{
      'k': instance.k.toJson(),
      'd': instance.d.toJson(),
      'j': instance.j.toJson(),
    };

KDJDisplayConfig _$KDJDisplayConfigFromJson(Map<String, dynamic> json) =>
    KDJDisplayConfig(
      pointRadius: (json['pointRadius'] as num?)?.toDouble() ?? 0.0,
      showCrossPoint: json['showCrossPoint'] as bool? ?? false,
      precision: (json['precision'] as num?)?.toInt() ?? 2,
      showPeriodInTips: json['showPeriodInTips'] as bool? ?? true,
    );

Map<String, dynamic> _$KDJDisplayConfigToJson(KDJDisplayConfig instance) =>
    <String, dynamic>{
      'pointRadius': instance.pointRadius,
      'showCrossPoint': instance.showCrossPoint,
      'precision': instance.precision,
      'showPeriodInTips': instance.showPeriodInTips,
    };
