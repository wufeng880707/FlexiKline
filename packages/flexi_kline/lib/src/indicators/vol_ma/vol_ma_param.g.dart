// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vol_ma_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VolMALineConfigCWProxy {
  VolMALineConfig id(String id);

  VolMALineConfig enabled(bool enabled);

  VolMALineConfig period(int period);

  VolMALineConfig color(Color color);

  VolMALineConfig width(double width);

  VolMALineConfig opacity(double opacity);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMALineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMALineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMALineConfig call({
    String id,
    bool enabled,
    int period,
    Color color,
    double width,
    double opacity,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolMALineConfig.copyWith(...)` or call `instanceOfVolMALineConfig.copyWith.fieldName(value)` for a single field.
class _$VolMALineConfigCWProxyImpl implements _$VolMALineConfigCWProxy {
  const _$VolMALineConfigCWProxyImpl(this._value);

  final VolMALineConfig _value;

  @override
  VolMALineConfig id(String id) => call(id: id);

  @override
  VolMALineConfig enabled(bool enabled) => call(enabled: enabled);

  @override
  VolMALineConfig period(int period) => call(period: period);

  @override
  VolMALineConfig color(Color color) => call(color: color);

  @override
  VolMALineConfig width(double width) => call(width: width);

  @override
  VolMALineConfig opacity(double opacity) => call(opacity: opacity);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMALineConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMALineConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMALineConfig call({
    Object? id = const $CopyWithPlaceholder(),
    Object? enabled = const $CopyWithPlaceholder(),
    Object? period = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? width = const $CopyWithPlaceholder(),
    Object? opacity = const $CopyWithPlaceholder(),
  }) {
    return VolMALineConfig(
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
      opacity: opacity == const $CopyWithPlaceholder() || opacity == null
          ? _value.opacity
          // ignore: cast_nullable_to_non_nullable
          : opacity as double,
    );
  }
}

extension $VolMALineConfigCopyWith on VolMALineConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolMALineConfig.copyWith(...)` or `instanceOfVolMALineConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolMALineConfigCWProxy get copyWith => _$VolMALineConfigCWProxyImpl(this);
}

abstract class _$VolMAValidationConfigCWProxy {
  VolMAValidationConfig minPeriod(int minPeriod);

  VolMAValidationConfig maxPeriod(int maxPeriod);

  VolMAValidationConfig allowDuplicate(bool allowDuplicate);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMAValidationConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMAValidationConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMAValidationConfig call({
    int minPeriod,
    int maxPeriod,
    bool allowDuplicate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolMAValidationConfig.copyWith(...)` or call `instanceOfVolMAValidationConfig.copyWith.fieldName(value)` for a single field.
class _$VolMAValidationConfigCWProxyImpl
    implements _$VolMAValidationConfigCWProxy {
  const _$VolMAValidationConfigCWProxyImpl(this._value);

  final VolMAValidationConfig _value;

  @override
  VolMAValidationConfig minPeriod(int minPeriod) => call(minPeriod: minPeriod);

  @override
  VolMAValidationConfig maxPeriod(int maxPeriod) => call(maxPeriod: maxPeriod);

  @override
  VolMAValidationConfig allowDuplicate(bool allowDuplicate) =>
      call(allowDuplicate: allowDuplicate);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMAValidationConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMAValidationConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMAValidationConfig call({
    Object? minPeriod = const $CopyWithPlaceholder(),
    Object? maxPeriod = const $CopyWithPlaceholder(),
    Object? allowDuplicate = const $CopyWithPlaceholder(),
  }) {
    return VolMAValidationConfig(
      minPeriod: minPeriod == const $CopyWithPlaceholder() || minPeriod == null
          ? _value.minPeriod
          // ignore: cast_nullable_to_non_nullable
          : minPeriod as int,
      maxPeriod: maxPeriod == const $CopyWithPlaceholder() || maxPeriod == null
          ? _value.maxPeriod
          // ignore: cast_nullable_to_non_nullable
          : maxPeriod as int,
      allowDuplicate:
          allowDuplicate == const $CopyWithPlaceholder() ||
              allowDuplicate == null
          ? _value.allowDuplicate
          // ignore: cast_nullable_to_non_nullable
          : allowDuplicate as bool,
    );
  }
}

extension $VolMAValidationConfigCopyWith on VolMAValidationConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolMAValidationConfig.copyWith(...)` or `instanceOfVolMAValidationConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolMAValidationConfigCWProxy get copyWith =>
      _$VolMAValidationConfigCWProxyImpl(this);
}

abstract class _$VolMAVolumeConfigCWProxy {
  VolMAVolumeConfig useTrendColor(bool useTrendColor);

  VolMAVolumeConfig bullishColor(Color bullishColor);

  VolMAVolumeConfig bearishColor(Color bearishColor);

  VolMAVolumeConfig opacity(double opacity);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMAVolumeConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMAVolumeConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMAVolumeConfig call({
    bool useTrendColor,
    Color bullishColor,
    Color bearishColor,
    double opacity,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolMAVolumeConfig.copyWith(...)` or call `instanceOfVolMAVolumeConfig.copyWith.fieldName(value)` for a single field.
class _$VolMAVolumeConfigCWProxyImpl implements _$VolMAVolumeConfigCWProxy {
  const _$VolMAVolumeConfigCWProxyImpl(this._value);

  final VolMAVolumeConfig _value;

  @override
  VolMAVolumeConfig useTrendColor(bool useTrendColor) =>
      call(useTrendColor: useTrendColor);

  @override
  VolMAVolumeConfig bullishColor(Color bullishColor) =>
      call(bullishColor: bullishColor);

  @override
  VolMAVolumeConfig bearishColor(Color bearishColor) =>
      call(bearishColor: bearishColor);

  @override
  VolMAVolumeConfig opacity(double opacity) => call(opacity: opacity);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMAVolumeConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMAVolumeConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMAVolumeConfig call({
    Object? useTrendColor = const $CopyWithPlaceholder(),
    Object? bullishColor = const $CopyWithPlaceholder(),
    Object? bearishColor = const $CopyWithPlaceholder(),
    Object? opacity = const $CopyWithPlaceholder(),
  }) {
    return VolMAVolumeConfig(
      useTrendColor:
          useTrendColor == const $CopyWithPlaceholder() || useTrendColor == null
          ? _value.useTrendColor
          // ignore: cast_nullable_to_non_nullable
          : useTrendColor as bool,
      bullishColor:
          bullishColor == const $CopyWithPlaceholder() || bullishColor == null
          ? _value.bullishColor
          // ignore: cast_nullable_to_non_nullable
          : bullishColor as Color,
      bearishColor:
          bearishColor == const $CopyWithPlaceholder() || bearishColor == null
          ? _value.bearishColor
          // ignore: cast_nullable_to_non_nullable
          : bearishColor as Color,
      opacity: opacity == const $CopyWithPlaceholder() || opacity == null
          ? _value.opacity
          // ignore: cast_nullable_to_non_nullable
          : opacity as double,
    );
  }
}

extension $VolMAVolumeConfigCopyWith on VolMAVolumeConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolMAVolumeConfig.copyWith(...)` or `instanceOfVolMAVolumeConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolMAVolumeConfigCWProxy get copyWith =>
      _$VolMAVolumeConfigCWProxyImpl(this);
}

abstract class _$VolMADisplayConfigCWProxy {
  VolMADisplayConfig pointRadius(double pointRadius);

  VolMADisplayConfig showCrossPoint(bool showCrossPoint);

  VolMADisplayConfig precision(int precision);

  VolMADisplayConfig showPeriodInTips(bool showPeriodInTips);

  VolMADisplayConfig showVolInTips(bool showVolInTips);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMADisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMADisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMADisplayConfig call({
    double pointRadius,
    bool showCrossPoint,
    int precision,
    bool showPeriodInTips,
    bool showVolInTips,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolMADisplayConfig.copyWith(...)` or call `instanceOfVolMADisplayConfig.copyWith.fieldName(value)` for a single field.
class _$VolMADisplayConfigCWProxyImpl implements _$VolMADisplayConfigCWProxy {
  const _$VolMADisplayConfigCWProxyImpl(this._value);

  final VolMADisplayConfig _value;

  @override
  VolMADisplayConfig pointRadius(double pointRadius) =>
      call(pointRadius: pointRadius);

  @override
  VolMADisplayConfig showCrossPoint(bool showCrossPoint) =>
      call(showCrossPoint: showCrossPoint);

  @override
  VolMADisplayConfig precision(int precision) => call(precision: precision);

  @override
  VolMADisplayConfig showPeriodInTips(bool showPeriodInTips) =>
      call(showPeriodInTips: showPeriodInTips);

  @override
  VolMADisplayConfig showVolInTips(bool showVolInTips) =>
      call(showVolInTips: showVolInTips);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMADisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMADisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMADisplayConfig call({
    Object? pointRadius = const $CopyWithPlaceholder(),
    Object? showCrossPoint = const $CopyWithPlaceholder(),
    Object? precision = const $CopyWithPlaceholder(),
    Object? showPeriodInTips = const $CopyWithPlaceholder(),
    Object? showVolInTips = const $CopyWithPlaceholder(),
  }) {
    return VolMADisplayConfig(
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
      showVolInTips:
          showVolInTips == const $CopyWithPlaceholder() || showVolInTips == null
          ? _value.showVolInTips
          // ignore: cast_nullable_to_non_nullable
          : showVolInTips as bool,
    );
  }
}

extension $VolMADisplayConfigCopyWith on VolMADisplayConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolMADisplayConfig.copyWith(...)` or `instanceOfVolMADisplayConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolMADisplayConfigCWProxy get copyWith =>
      _$VolMADisplayConfigCWProxyImpl(this);
}

abstract class _$VolMaParamCWProxy {
  VolMaParam maxLines(int maxLines);

  VolMaParam lines(List<VolMALineConfig> lines);

  VolMaParam validation(VolMAValidationConfig validation);

  VolMaParam volume(VolMAVolumeConfig volume);

  VolMaParam display(VolMADisplayConfig display);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMaParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMaParam(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMaParam call({
    int maxLines,
    List<VolMALineConfig> lines,
    VolMAValidationConfig validation,
    VolMAVolumeConfig volume,
    VolMADisplayConfig display,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolMaParam.copyWith(...)` or call `instanceOfVolMaParam.copyWith.fieldName(value)` for a single field.
class _$VolMaParamCWProxyImpl implements _$VolMaParamCWProxy {
  const _$VolMaParamCWProxyImpl(this._value);

  final VolMaParam _value;

  @override
  VolMaParam maxLines(int maxLines) => call(maxLines: maxLines);

  @override
  VolMaParam lines(List<VolMALineConfig> lines) => call(lines: lines);

  @override
  VolMaParam validation(VolMAValidationConfig validation) =>
      call(validation: validation);

  @override
  VolMaParam volume(VolMAVolumeConfig volume) => call(volume: volume);

  @override
  VolMaParam display(VolMADisplayConfig display) => call(display: display);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMaParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMaParam(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMaParam call({
    Object? maxLines = const $CopyWithPlaceholder(),
    Object? lines = const $CopyWithPlaceholder(),
    Object? validation = const $CopyWithPlaceholder(),
    Object? volume = const $CopyWithPlaceholder(),
    Object? display = const $CopyWithPlaceholder(),
  }) {
    return VolMaParam(
      maxLines: maxLines == const $CopyWithPlaceholder() || maxLines == null
          ? _value.maxLines
          // ignore: cast_nullable_to_non_nullable
          : maxLines as int,
      lines: lines == const $CopyWithPlaceholder() || lines == null
          ? _value.lines
          // ignore: cast_nullable_to_non_nullable
          : lines as List<VolMALineConfig>,
      validation:
          validation == const $CopyWithPlaceholder() || validation == null
          ? _value.validation
          // ignore: cast_nullable_to_non_nullable
          : validation as VolMAValidationConfig,
      volume: volume == const $CopyWithPlaceholder() || volume == null
          ? _value.volume
          // ignore: cast_nullable_to_non_nullable
          : volume as VolMAVolumeConfig,
      display: display == const $CopyWithPlaceholder() || display == null
          ? _value.display
          // ignore: cast_nullable_to_non_nullable
          : display as VolMADisplayConfig,
    );
  }
}

extension $VolMaParamCopyWith on VolMaParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolMaParam.copyWith(...)` or `instanceOfVolMaParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolMaParamCWProxy get copyWith => _$VolMaParamCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VolMALineConfig _$VolMALineConfigFromJson(Map<String, dynamic> json) =>
    VolMALineConfig(
      id: json['id'] as String,
      enabled: json['enabled'] as bool? ?? true,
      period: (json['period'] as num).toInt(),
      color: const ColorConverter().fromJson(json['color'] as String),
      width: (json['width'] as num?)?.toDouble() ?? 1.0,
      opacity: (json['opacity'] as num?)?.toDouble() ?? 0.8,
    );

Map<String, dynamic> _$VolMALineConfigToJson(VolMALineConfig instance) =>
    <String, dynamic>{
      'id': instance.id,
      'enabled': instance.enabled,
      'period': instance.period,
      'color': const ColorConverter().toJson(instance.color),
      'width': instance.width,
      'opacity': instance.opacity,
    };

VolMAValidationConfig _$VolMAValidationConfigFromJson(
  Map<String, dynamic> json,
) => VolMAValidationConfig(
  minPeriod: (json['minPeriod'] as num?)?.toInt() ?? 1,
  maxPeriod: (json['maxPeriod'] as num?)?.toInt() ?? 1000,
  allowDuplicate: json['allowDuplicate'] as bool? ?? false,
);

Map<String, dynamic> _$VolMAValidationConfigToJson(
  VolMAValidationConfig instance,
) => <String, dynamic>{
  'minPeriod': instance.minPeriod,
  'maxPeriod': instance.maxPeriod,
  'allowDuplicate': instance.allowDuplicate,
};

VolMAVolumeConfig _$VolMAVolumeConfigFromJson(Map<String, dynamic> json) =>
    VolMAVolumeConfig(
      useTrendColor: json['useTrendColor'] as bool? ?? true,
      bullishColor: json['bullishColor'] == null
          ? const Color(0xff4caf50)
          : const ColorConverter().fromJson(json['bullishColor'] as String),
      bearishColor: json['bearishColor'] == null
          ? const Color(0xfff44336)
          : const ColorConverter().fromJson(json['bearishColor'] as String),
      opacity: (json['opacity'] as num?)?.toDouble() ?? 0.6,
    );

Map<String, dynamic> _$VolMAVolumeConfigToJson(VolMAVolumeConfig instance) =>
    <String, dynamic>{
      'useTrendColor': instance.useTrendColor,
      'bullishColor': const ColorConverter().toJson(instance.bullishColor),
      'bearishColor': const ColorConverter().toJson(instance.bearishColor),
      'opacity': instance.opacity,
    };

VolMADisplayConfig _$VolMADisplayConfigFromJson(Map<String, dynamic> json) =>
    VolMADisplayConfig(
      pointRadius: (json['pointRadius'] as num?)?.toDouble() ?? 0.0,
      showCrossPoint: json['showCrossPoint'] as bool? ?? false,
      precision: (json['precision'] as num?)?.toInt() ?? 0,
      showPeriodInTips: json['showPeriodInTips'] as bool? ?? true,
      showVolInTips: json['showVolInTips'] as bool? ?? true,
    );

Map<String, dynamic> _$VolMADisplayConfigToJson(VolMADisplayConfig instance) =>
    <String, dynamic>{
      'pointRadius': instance.pointRadius,
      'showCrossPoint': instance.showCrossPoint,
      'precision': instance.precision,
      'showPeriodInTips': instance.showPeriodInTips,
      'showVolInTips': instance.showVolInTips,
    };

VolMaParam _$VolMaParamFromJson(Map<String, dynamic> json) => VolMaParam(
  maxLines: (json['maxLines'] as num?)?.toInt() ?? 10,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => VolMALineConfig.fromJson(e as Map<String, dynamic>))
      .toList(),
  validation: json['validation'] == null
      ? const VolMAValidationConfig()
      : VolMAValidationConfig.fromJson(
          json['validation'] as Map<String, dynamic>,
        ),
  volume: json['volume'] == null
      ? const VolMAVolumeConfig()
      : VolMAVolumeConfig.fromJson(json['volume'] as Map<String, dynamic>),
  display: json['display'] == null
      ? const VolMADisplayConfig()
      : VolMADisplayConfig.fromJson(json['display'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VolMaParamToJson(VolMaParam instance) =>
    <String, dynamic>{
      'maxLines': instance.maxLines,
      'lines': instance.lines.map((e) => e.toJson()).toList(),
      'validation': instance.validation.toJson(),
      'volume': instance.volume.toJson(),
      'display': instance.display.toJson(),
    };
