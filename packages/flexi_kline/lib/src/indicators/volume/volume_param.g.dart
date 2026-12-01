// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VolumeBarConfigCWProxy {
  VolumeBarConfig useTrendColor(bool useTrendColor);

  VolumeBarConfig bullishColor(Color bullishColor);

  VolumeBarConfig bearishColor(Color bearishColor);

  VolumeBarConfig opacity(double opacity);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeBarConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeBarConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeBarConfig call({
    bool useTrendColor,
    Color bullishColor,
    Color bearishColor,
    double opacity,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolumeBarConfig.copyWith(...)` or call `instanceOfVolumeBarConfig.copyWith.fieldName(value)` for a single field.
class _$VolumeBarConfigCWProxyImpl implements _$VolumeBarConfigCWProxy {
  const _$VolumeBarConfigCWProxyImpl(this._value);

  final VolumeBarConfig _value;

  @override
  VolumeBarConfig useTrendColor(bool useTrendColor) =>
      call(useTrendColor: useTrendColor);

  @override
  VolumeBarConfig bullishColor(Color bullishColor) =>
      call(bullishColor: bullishColor);

  @override
  VolumeBarConfig bearishColor(Color bearishColor) =>
      call(bearishColor: bearishColor);

  @override
  VolumeBarConfig opacity(double opacity) => call(opacity: opacity);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeBarConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeBarConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeBarConfig call({
    Object? useTrendColor = const $CopyWithPlaceholder(),
    Object? bullishColor = const $CopyWithPlaceholder(),
    Object? bearishColor = const $CopyWithPlaceholder(),
    Object? opacity = const $CopyWithPlaceholder(),
  }) {
    return VolumeBarConfig(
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

extension $VolumeBarConfigCopyWith on VolumeBarConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolumeBarConfig.copyWith(...)` or `instanceOfVolumeBarConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolumeBarConfigCWProxy get copyWith => _$VolumeBarConfigCWProxyImpl(this);
}

abstract class _$VolumeDisplayConfigCWProxy {
  VolumeDisplayConfig precision(int precision);

  VolumeDisplayConfig showVolInTips(bool showVolInTips);

  VolumeDisplayConfig compactDisplay(bool compactDisplay);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeDisplayConfig call({
    int precision,
    bool showVolInTips,
    bool compactDisplay,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolumeDisplayConfig.copyWith(...)` or call `instanceOfVolumeDisplayConfig.copyWith.fieldName(value)` for a single field.
class _$VolumeDisplayConfigCWProxyImpl implements _$VolumeDisplayConfigCWProxy {
  const _$VolumeDisplayConfigCWProxyImpl(this._value);

  final VolumeDisplayConfig _value;

  @override
  VolumeDisplayConfig precision(int precision) => call(precision: precision);

  @override
  VolumeDisplayConfig showVolInTips(bool showVolInTips) =>
      call(showVolInTips: showVolInTips);

  @override
  VolumeDisplayConfig compactDisplay(bool compactDisplay) =>
      call(compactDisplay: compactDisplay);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeDisplayConfig call({
    Object? precision = const $CopyWithPlaceholder(),
    Object? showVolInTips = const $CopyWithPlaceholder(),
    Object? compactDisplay = const $CopyWithPlaceholder(),
  }) {
    return VolumeDisplayConfig(
      precision: precision == const $CopyWithPlaceholder() || precision == null
          ? _value.precision
          // ignore: cast_nullable_to_non_nullable
          : precision as int,
      showVolInTips:
          showVolInTips == const $CopyWithPlaceholder() || showVolInTips == null
          ? _value.showVolInTips
          // ignore: cast_nullable_to_non_nullable
          : showVolInTips as bool,
      compactDisplay:
          compactDisplay == const $CopyWithPlaceholder() ||
              compactDisplay == null
          ? _value.compactDisplay
          // ignore: cast_nullable_to_non_nullable
          : compactDisplay as bool,
    );
  }
}

extension $VolumeDisplayConfigCopyWith on VolumeDisplayConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolumeDisplayConfig.copyWith(...)` or `instanceOfVolumeDisplayConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolumeDisplayConfigCWProxy get copyWith =>
      _$VolumeDisplayConfigCWProxyImpl(this);
}

abstract class _$VolumeParamCWProxy {
  VolumeParam showInMain(bool showInMain);

  VolumeParam heightRatio(double heightRatio);

  VolumeParam volume(VolumeBarConfig volume);

  VolumeParam display(VolumeDisplayConfig display);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeParam(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeParam call({
    bool showInMain,
    double heightRatio,
    VolumeBarConfig volume,
    VolumeDisplayConfig display,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolumeParam.copyWith(...)` or call `instanceOfVolumeParam.copyWith.fieldName(value)` for a single field.
class _$VolumeParamCWProxyImpl implements _$VolumeParamCWProxy {
  const _$VolumeParamCWProxyImpl(this._value);

  final VolumeParam _value;

  @override
  VolumeParam showInMain(bool showInMain) => call(showInMain: showInMain);

  @override
  VolumeParam heightRatio(double heightRatio) => call(heightRatio: heightRatio);

  @override
  VolumeParam volume(VolumeBarConfig volume) => call(volume: volume);

  @override
  VolumeParam display(VolumeDisplayConfig display) => call(display: display);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeParam(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeParam call({
    Object? showInMain = const $CopyWithPlaceholder(),
    Object? heightRatio = const $CopyWithPlaceholder(),
    Object? volume = const $CopyWithPlaceholder(),
    Object? display = const $CopyWithPlaceholder(),
  }) {
    return VolumeParam(
      showInMain:
          showInMain == const $CopyWithPlaceholder() || showInMain == null
          ? _value.showInMain
          // ignore: cast_nullable_to_non_nullable
          : showInMain as bool,
      heightRatio:
          heightRatio == const $CopyWithPlaceholder() || heightRatio == null
          ? _value.heightRatio
          // ignore: cast_nullable_to_non_nullable
          : heightRatio as double,
      volume: volume == const $CopyWithPlaceholder() || volume == null
          ? _value.volume
          // ignore: cast_nullable_to_non_nullable
          : volume as VolumeBarConfig,
      display: display == const $CopyWithPlaceholder() || display == null
          ? _value.display
          // ignore: cast_nullable_to_non_nullable
          : display as VolumeDisplayConfig,
    );
  }
}

extension $VolumeParamCopyWith on VolumeParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolumeParam.copyWith(...)` or `instanceOfVolumeParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolumeParamCWProxy get copyWith => _$VolumeParamCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VolumeBarConfig _$VolumeBarConfigFromJson(Map<String, dynamic> json) =>
    VolumeBarConfig(
      useTrendColor: json['useTrendColor'] as bool? ?? true,
      bullishColor: json['bullishColor'] == null
          ? const Color(0xff4caf50)
          : const ColorConverter().fromJson(json['bullishColor'] as String),
      bearishColor: json['bearishColor'] == null
          ? const Color(0xfff44336)
          : const ColorConverter().fromJson(json['bearishColor'] as String),
      opacity: (json['opacity'] as num?)?.toDouble() ?? 0.6,
    );

Map<String, dynamic> _$VolumeBarConfigToJson(VolumeBarConfig instance) =>
    <String, dynamic>{
      'useTrendColor': instance.useTrendColor,
      'bullishColor': const ColorConverter().toJson(instance.bullishColor),
      'bearishColor': const ColorConverter().toJson(instance.bearishColor),
      'opacity': instance.opacity,
    };

VolumeDisplayConfig _$VolumeDisplayConfigFromJson(Map<String, dynamic> json) =>
    VolumeDisplayConfig(
      precision: (json['precision'] as num?)?.toInt() ?? 0,
      showVolInTips: json['showVolInTips'] as bool? ?? true,
      compactDisplay: json['compactDisplay'] as bool? ?? true,
    );

Map<String, dynamic> _$VolumeDisplayConfigToJson(
  VolumeDisplayConfig instance,
) => <String, dynamic>{
  'precision': instance.precision,
  'showVolInTips': instance.showVolInTips,
  'compactDisplay': instance.compactDisplay,
};

VolumeParam _$VolumeParamFromJson(Map<String, dynamic> json) => VolumeParam(
  showInMain: json['showInMain'] as bool? ?? true,
  heightRatio: (json['heightRatio'] as num?)?.toDouble() ?? 0.3,
  volume: json['volume'] == null
      ? const VolumeBarConfig()
      : VolumeBarConfig.fromJson(json['volume'] as Map<String, dynamic>),
  display: json['display'] == null
      ? const VolumeDisplayConfig()
      : VolumeDisplayConfig.fromJson(json['display'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VolumeParamToJson(VolumeParam instance) =>
    <String, dynamic>{
      'showInMain': instance.showInMain,
      'heightRatio': instance.heightRatio,
      'volume': instance.volume.toJson(),
      'display': instance.display.toJson(),
    };
