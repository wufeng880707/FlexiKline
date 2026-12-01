// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avl_param.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AVLParamCWProxy {
  AVLParam appearance(AVLAppearanceConfig appearance);

  AVLParam display(AVLDisplayConfig display);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AVLParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AVLParam(...).copyWith(id: 12, name: "My name")
  /// ```
  AVLParam call({AVLAppearanceConfig appearance, AVLDisplayConfig display});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAVLParam.copyWith(...)` or call `instanceOfAVLParam.copyWith.fieldName(value)` for a single field.
class _$AVLParamCWProxyImpl implements _$AVLParamCWProxy {
  const _$AVLParamCWProxyImpl(this._value);

  final AVLParam _value;

  @override
  AVLParam appearance(AVLAppearanceConfig appearance) =>
      call(appearance: appearance);

  @override
  AVLParam display(AVLDisplayConfig display) => call(display: display);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AVLParam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AVLParam(...).copyWith(id: 12, name: "My name")
  /// ```
  AVLParam call({
    Object? appearance = const $CopyWithPlaceholder(),
    Object? display = const $CopyWithPlaceholder(),
  }) {
    return AVLParam(
      appearance:
          appearance == const $CopyWithPlaceholder() || appearance == null
          ? _value.appearance
          // ignore: cast_nullable_to_non_nullable
          : appearance as AVLAppearanceConfig,
      display: display == const $CopyWithPlaceholder() || display == null
          ? _value.display
          // ignore: cast_nullable_to_non_nullable
          : display as AVLDisplayConfig,
    );
  }
}

extension $AVLParamCopyWith on AVLParam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAVLParam.copyWith(...)` or `instanceOfAVLParam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AVLParamCWProxy get copyWith => _$AVLParamCWProxyImpl(this);
}

abstract class _$AVLAppearanceConfigCWProxy {
  AVLAppearanceConfig color(Color color);

  AVLAppearanceConfig lineWidth(double lineWidth);

  AVLAppearanceConfig dashWidth(double dashWidth);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AVLAppearanceConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AVLAppearanceConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  AVLAppearanceConfig call({Color color, double lineWidth, double dashWidth});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAVLAppearanceConfig.copyWith(...)` or call `instanceOfAVLAppearanceConfig.copyWith.fieldName(value)` for a single field.
class _$AVLAppearanceConfigCWProxyImpl implements _$AVLAppearanceConfigCWProxy {
  const _$AVLAppearanceConfigCWProxyImpl(this._value);

  final AVLAppearanceConfig _value;

  @override
  AVLAppearanceConfig color(Color color) => call(color: color);

  @override
  AVLAppearanceConfig lineWidth(double lineWidth) => call(lineWidth: lineWidth);

  @override
  AVLAppearanceConfig dashWidth(double dashWidth) => call(dashWidth: dashWidth);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AVLAppearanceConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AVLAppearanceConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  AVLAppearanceConfig call({
    Object? color = const $CopyWithPlaceholder(),
    Object? lineWidth = const $CopyWithPlaceholder(),
    Object? dashWidth = const $CopyWithPlaceholder(),
  }) {
    return AVLAppearanceConfig(
      color: color == const $CopyWithPlaceholder() || color == null
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as Color,
      lineWidth: lineWidth == const $CopyWithPlaceholder() || lineWidth == null
          ? _value.lineWidth
          // ignore: cast_nullable_to_non_nullable
          : lineWidth as double,
      dashWidth: dashWidth == const $CopyWithPlaceholder() || dashWidth == null
          ? _value.dashWidth
          // ignore: cast_nullable_to_non_nullable
          : dashWidth as double,
    );
  }
}

extension $AVLAppearanceConfigCopyWith on AVLAppearanceConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAVLAppearanceConfig.copyWith(...)` or `instanceOfAVLAppearanceConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AVLAppearanceConfigCWProxy get copyWith =>
      _$AVLAppearanceConfigCWProxyImpl(this);
}

abstract class _$AVLDisplayConfigCWProxy {
  AVLDisplayConfig precision(int precision);

  AVLDisplayConfig showInTips(bool showInTips);

  AVLDisplayConfig tipsLabel(String tipsLabel);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AVLDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AVLDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  AVLDisplayConfig call({int precision, bool showInTips, String tipsLabel});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAVLDisplayConfig.copyWith(...)` or call `instanceOfAVLDisplayConfig.copyWith.fieldName(value)` for a single field.
class _$AVLDisplayConfigCWProxyImpl implements _$AVLDisplayConfigCWProxy {
  const _$AVLDisplayConfigCWProxyImpl(this._value);

  final AVLDisplayConfig _value;

  @override
  AVLDisplayConfig precision(int precision) => call(precision: precision);

  @override
  AVLDisplayConfig showInTips(bool showInTips) => call(showInTips: showInTips);

  @override
  AVLDisplayConfig tipsLabel(String tipsLabel) => call(tipsLabel: tipsLabel);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `AVLDisplayConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AVLDisplayConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  AVLDisplayConfig call({
    Object? precision = const $CopyWithPlaceholder(),
    Object? showInTips = const $CopyWithPlaceholder(),
    Object? tipsLabel = const $CopyWithPlaceholder(),
  }) {
    return AVLDisplayConfig(
      precision: precision == const $CopyWithPlaceholder() || precision == null
          ? _value.precision
          // ignore: cast_nullable_to_non_nullable
          : precision as int,
      showInTips:
          showInTips == const $CopyWithPlaceholder() || showInTips == null
          ? _value.showInTips
          // ignore: cast_nullable_to_non_nullable
          : showInTips as bool,
      tipsLabel: tipsLabel == const $CopyWithPlaceholder() || tipsLabel == null
          ? _value.tipsLabel
          // ignore: cast_nullable_to_non_nullable
          : tipsLabel as String,
    );
  }
}

extension $AVLDisplayConfigCopyWith on AVLDisplayConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAVLDisplayConfig.copyWith(...)` or `instanceOfAVLDisplayConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AVLDisplayConfigCWProxy get copyWith => _$AVLDisplayConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AVLParam _$AVLParamFromJson(Map<String, dynamic> json) => AVLParam(
  appearance: json['appearance'] == null
      ? const AVLAppearanceConfig()
      : AVLAppearanceConfig.fromJson(
          json['appearance'] as Map<String, dynamic>,
        ),
  display: json['display'] == null
      ? const AVLDisplayConfig()
      : AVLDisplayConfig.fromJson(json['display'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AVLParamToJson(AVLParam instance) => <String, dynamic>{
  'appearance': instance.appearance.toJson(),
  'display': instance.display.toJson(),
};

AVLAppearanceConfig _$AVLAppearanceConfigFromJson(Map<String, dynamic> json) =>
    AVLAppearanceConfig(
      color: json['color'] == null
          ? const Color(0xffff5722)
          : const ColorConverter().fromJson(json['color'] as String),
      lineWidth: (json['lineWidth'] as num?)?.toDouble() ?? 1.0,
      dashWidth: (json['dashWidth'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$AVLAppearanceConfigToJson(
  AVLAppearanceConfig instance,
) => <String, dynamic>{
  'color': const ColorConverter().toJson(instance.color),
  'lineWidth': instance.lineWidth,
  'dashWidth': instance.dashWidth,
};

AVLDisplayConfig _$AVLDisplayConfigFromJson(Map<String, dynamic> json) =>
    AVLDisplayConfig(
      precision: (json['precision'] as num?)?.toInt() ?? 2,
      showInTips: json['showInTips'] as bool? ?? true,
      tipsLabel: json['tipsLabel'] as String? ?? 'AVL',
    );

Map<String, dynamic> _$AVLDisplayConfigToJson(AVLDisplayConfig instance) =>
    <String, dynamic>{
      'precision': instance.precision,
      'showInTips': instance.showInTips,
      'tipsLabel': instance.tipsLabel,
    };
