// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sar_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SARParamCWProxy {
  SARParam periods(SARPeriodsConfig periods);

  SARParam appearance(SARAppearanceConfig appearance);

  SARParam display(SARDisplayConfig display);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARParam(...).copyWith(id: 12, name: "My name")
  /// ```
  SARParam call({
    SARPeriodsConfig periods,
    SARAppearanceConfig appearance,
    SARDisplayConfig display,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSARParam.copyWith(...)` or call `instanceOfSARParam.copyWith.fieldName(value)` for a single field.
class _$SARParamCWProxyImpl implements _$SARParamCWProxy {
  const _$SARParamCWProxyImpl(this._value);

  final SARParam _value;

  @override
  SARParam periods(SARPeriodsConfig periods) => call(periods: periods);

  @override
  SARParam appearance(SARAppearanceConfig appearance) =>
      call(appearance: appearance);

  @override
  SARParam display(SARDisplayConfig display) => call(display: display);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARParam(...).copyWith(id: 12, name: "My name")
  /// ```
  SARParam call({
    Object? periods = const $CopyWithPlaceholder(),
    Object? appearance = const $CopyWithPlaceholder(),
    Object? display = const $CopyWithPlaceholder(),
  }) {
    return SARParam(
      periods: periods == const $CopyWithPlaceholder() || periods == null
          ? _value.periods
          // ignore: cast_nullable_to_non_nullable
          : periods as SARPeriodsConfig,
      appearance:
          appearance == const $CopyWithPlaceholder() || appearance == null
          ? _value.appearance
          // ignore: cast_nullable_to_non_nullable
          : appearance as SARAppearanceConfig,
      display: display == const $CopyWithPlaceholder() || display == null
          ? _value.display
          // ignore: cast_nullable_to_non_nullable
          : display as SARDisplayConfig,
    );
  }
}

extension $SARParamCopyWith on SARParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSARParam.copyWith(...)` or `instanceOfSARParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SARParamCWProxy get copyWith => _$SARParamCWProxyImpl(this);
}

abstract class _$SARPeriodsConfigCWProxy {
  SARPeriodsConfig start(double start);

  SARPeriodsConfig max(double max);

  SARPeriodsConfig step(double step);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARPeriodsConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARPeriodsConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SARPeriodsConfig call({double start, double max, double step});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSARPeriodsConfig.copyWith(...)` or call `instanceOfSARPeriodsConfig.copyWith.fieldName(value)` for a single field.
class _$SARPeriodsConfigCWProxyImpl implements _$SARPeriodsConfigCWProxy {
  const _$SARPeriodsConfigCWProxyImpl(this._value);

  final SARPeriodsConfig _value;

  @override
  SARPeriodsConfig start(double start) => call(start: start);

  @override
  SARPeriodsConfig max(double max) => call(max: max);

  @override
  SARPeriodsConfig step(double step) => call(step: step);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARPeriodsConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARPeriodsConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SARPeriodsConfig call({
    Object? start = const $CopyWithPlaceholder(),
    Object? max = const $CopyWithPlaceholder(),
    Object? step = const $CopyWithPlaceholder(),
  }) {
    return SARPeriodsConfig(
      start: start == const $CopyWithPlaceholder() || start == null
          ? _value.start
          // ignore: cast_nullable_to_non_nullable
          : start as double,
      max: max == const $CopyWithPlaceholder() || max == null
          ? _value.max
          // ignore: cast_nullable_to_non_nullable
          : max as double,
      step: step == const $CopyWithPlaceholder() || step == null
          ? _value.step
          // ignore: cast_nullable_to_non_nullable
          : step as double,
    );
  }
}

extension $SARPeriodsConfigCopyWith on SARPeriodsConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSARPeriodsConfig.copyWith(...)` or `instanceOfSARPeriodsConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SARPeriodsConfigCWProxy get copyWith => _$SARPeriodsConfigCWProxyImpl(this);
}

abstract class _$SARAppearanceConfigCWProxy {
  SARAppearanceConfig color(Color color);

  SARAppearanceConfig pointRadius(double pointRadius);

  SARAppearanceConfig borderWidth(double borderWidth);

  SARAppearanceConfig minRadius(double minRadius);

  SARAppearanceConfig maxRadius(double maxRadius);

  SARAppearanceConfig useTrendColor(bool useTrendColor);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARAppearanceConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARAppearanceConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SARAppearanceConfig call({
    Color color,
    double pointRadius,
    double borderWidth,
    double minRadius,
    double maxRadius,
    bool useTrendColor,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSARAppearanceConfig.copyWith(...)` or call `instanceOfSARAppearanceConfig.copyWith.fieldName(value)` for a single field.
class _$SARAppearanceConfigCWProxyImpl implements _$SARAppearanceConfigCWProxy {
  const _$SARAppearanceConfigCWProxyImpl(this._value);

  final SARAppearanceConfig _value;

  @override
  SARAppearanceConfig color(Color color) => call(color: color);

  @override
  SARAppearanceConfig pointRadius(double pointRadius) =>
      call(pointRadius: pointRadius);

  @override
  SARAppearanceConfig borderWidth(double borderWidth) =>
      call(borderWidth: borderWidth);

  @override
  SARAppearanceConfig minRadius(double minRadius) => call(minRadius: minRadius);

  @override
  SARAppearanceConfig maxRadius(double maxRadius) => call(maxRadius: maxRadius);

  @override
  SARAppearanceConfig useTrendColor(bool useTrendColor) =>
      call(useTrendColor: useTrendColor);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARAppearanceConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARAppearanceConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SARAppearanceConfig call({
    Object? color = const $CopyWithPlaceholder(),
    Object? pointRadius = const $CopyWithPlaceholder(),
    Object? borderWidth = const $CopyWithPlaceholder(),
    Object? minRadius = const $CopyWithPlaceholder(),
    Object? maxRadius = const $CopyWithPlaceholder(),
    Object? useTrendColor = const $CopyWithPlaceholder(),
  }) {
    return SARAppearanceConfig(
      color: color == const $CopyWithPlaceholder() || color == null
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as Color,
      pointRadius:
          pointRadius == const $CopyWithPlaceholder() || pointRadius == null
          ? _value.pointRadius
          // ignore: cast_nullable_to_non_nullable
          : pointRadius as double,
      borderWidth:
          borderWidth == const $CopyWithPlaceholder() || borderWidth == null
          ? _value.borderWidth
          // ignore: cast_nullable_to_non_nullable
          : borderWidth as double,
      minRadius: minRadius == const $CopyWithPlaceholder() || minRadius == null
          ? _value.minRadius
          // ignore: cast_nullable_to_non_nullable
          : minRadius as double,
      maxRadius: maxRadius == const $CopyWithPlaceholder() || maxRadius == null
          ? _value.maxRadius
          // ignore: cast_nullable_to_non_nullable
          : maxRadius as double,
      useTrendColor:
          useTrendColor == const $CopyWithPlaceholder() || useTrendColor == null
          ? _value.useTrendColor
          // ignore: cast_nullable_to_non_nullable
          : useTrendColor as bool,
    );
  }
}

extension $SARAppearanceConfigCopyWith on SARAppearanceConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSARAppearanceConfig.copyWith(...)` or `instanceOfSARAppearanceConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SARAppearanceConfigCWProxy get copyWith =>
      _$SARAppearanceConfigCWProxyImpl(this);
}

abstract class _$SARDisplayConfigCWProxy {
  SARDisplayConfig precision(int precision);

  SARDisplayConfig showPeriodInTips(bool showPeriodInTips);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SARDisplayConfig call({int precision, bool showPeriodInTips});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSARDisplayConfig.copyWith(...)` or call `instanceOfSARDisplayConfig.copyWith.fieldName(value)` for a single field.
class _$SARDisplayConfigCWProxyImpl implements _$SARDisplayConfigCWProxy {
  const _$SARDisplayConfigCWProxyImpl(this._value);

  final SARDisplayConfig _value;

  @override
  SARDisplayConfig precision(int precision) => call(precision: precision);

  @override
  SARDisplayConfig showPeriodInTips(bool showPeriodInTips) =>
      call(showPeriodInTips: showPeriodInTips);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SARDisplayConfig call({
    Object? precision = const $CopyWithPlaceholder(),
    Object? showPeriodInTips = const $CopyWithPlaceholder(),
  }) {
    return SARDisplayConfig(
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

extension $SARDisplayConfigCopyWith on SARDisplayConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSARDisplayConfig.copyWith(...)` or `instanceOfSARDisplayConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SARDisplayConfigCWProxy get copyWith => _$SARDisplayConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SARParam _$SARParamFromJson(Map<String, dynamic> json) => SARParam(
  periods: json['periods'] == null
      ? const SARPeriodsConfig()
      : SARPeriodsConfig.fromJson(json['periods'] as Map<String, dynamic>),
  appearance: json['appearance'] == null
      ? const SARAppearanceConfig()
      : SARAppearanceConfig.fromJson(
          json['appearance'] as Map<String, dynamic>,
        ),
  display: json['display'] == null
      ? const SARDisplayConfig()
      : SARDisplayConfig.fromJson(json['display'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SARParamToJson(SARParam instance) => <String, dynamic>{
  'periods': instance.periods.toJson(),
  'appearance': instance.appearance.toJson(),
  'display': instance.display.toJson(),
};

SARPeriodsConfig _$SARPeriodsConfigFromJson(Map<String, dynamic> json) =>
    SARPeriodsConfig(
      start: (json['start'] as num?)?.toDouble() ?? 0.02,
      max: (json['max'] as num?)?.toDouble() ?? 0.6,
      step: (json['step'] as num?)?.toDouble() ?? 0.02,
    );

Map<String, dynamic> _$SARPeriodsConfigToJson(SARPeriodsConfig instance) =>
    <String, dynamic>{
      'start': instance.start,
      'max': instance.max,
      'step': instance.step,
    };

SARAppearanceConfig _$SARAppearanceConfigFromJson(Map<String, dynamic> json) =>
    SARAppearanceConfig(
      color: json['color'] == null
          ? const Color(0xff9c27b0)
          : const ColorConverter().fromJson(json['color'] as String),
      pointRadius: (json['pointRadius'] as num?)?.toDouble() ?? 2.0,
      borderWidth: (json['borderWidth'] as num?)?.toDouble() ?? 0.5,
      minRadius: (json['minRadius'] as num?)?.toDouble() ?? 1.0,
      maxRadius: (json['maxRadius'] as num?)?.toDouble() ?? 4.0,
      useTrendColor: json['useTrendColor'] as bool? ?? true,
    );

Map<String, dynamic> _$SARAppearanceConfigToJson(
  SARAppearanceConfig instance,
) => <String, dynamic>{
  'color': const ColorConverter().toJson(instance.color),
  'pointRadius': instance.pointRadius,
  'borderWidth': instance.borderWidth,
  'minRadius': instance.minRadius,
  'maxRadius': instance.maxRadius,
  'useTrendColor': instance.useTrendColor,
};

SARDisplayConfig _$SARDisplayConfigFromJson(Map<String, dynamic> json) =>
    SARDisplayConfig(
      precision: (json['precision'] as num?)?.toInt() ?? 4,
      showPeriodInTips: json['showPeriodInTips'] as bool? ?? false,
    );

Map<String, dynamic> _$SARDisplayConfigToJson(SARDisplayConfig instance) =>
    <String, dynamic>{
      'precision': instance.precision,
      'showPeriodInTips': instance.showPeriodInTips,
    };
