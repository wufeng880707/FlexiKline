// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'obv.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$OBVIndicatorCWProxy {
  OBVIndicator zIndex(int zIndex);

  OBVIndicator height(double height);

  OBVIndicator padding(EdgeInsets padding);

  OBVIndicator calcParam(OBVParam calcParam);

  OBVIndicator tipsPadding(EdgeInsets tipsPadding);

  OBVIndicator tickCount(int tickCount);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `OBVIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// OBVIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  OBVIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    OBVParam calcParam,
    EdgeInsets tipsPadding,
    int tickCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfOBVIndicator.copyWith(...)` or call `instanceOfOBVIndicator.copyWith.fieldName(value)` for a single field.
class _$OBVIndicatorCWProxyImpl implements _$OBVIndicatorCWProxy {
  const _$OBVIndicatorCWProxyImpl(this._value);

  final OBVIndicator _value;

  @override
  OBVIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  OBVIndicator height(double height) => call(height: height);

  @override
  OBVIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  OBVIndicator calcParam(OBVParam calcParam) => call(calcParam: calcParam);

  @override
  OBVIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  OBVIndicator tickCount(int tickCount) => call(tickCount: tickCount);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `OBVIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// OBVIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  OBVIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
    Object? tickCount = const $CopyWithPlaceholder(),
  }) {
    return OBVIndicator(
      zIndex: zIndex == const $CopyWithPlaceholder() || zIndex == null
          ? _value.zIndex
          // ignore: cast_nullable_to_non_nullable
          : zIndex as int,
      height: height == const $CopyWithPlaceholder() || height == null
          ? _value.height
          // ignore: cast_nullable_to_non_nullable
          : height as double,
      padding: padding == const $CopyWithPlaceholder() || padding == null
          ? _value.padding
          // ignore: cast_nullable_to_non_nullable
          : padding as EdgeInsets,
      calcParam: calcParam == const $CopyWithPlaceholder() || calcParam == null
          ? _value.calcParam
          // ignore: cast_nullable_to_non_nullable
          : calcParam as OBVParam,
      tipsPadding:
          tipsPadding == const $CopyWithPlaceholder() || tipsPadding == null
          ? _value.tipsPadding
          // ignore: cast_nullable_to_non_nullable
          : tipsPadding as EdgeInsets,
      tickCount: tickCount == const $CopyWithPlaceholder() || tickCount == null
          ? _value.tickCount
          // ignore: cast_nullable_to_non_nullable
          : tickCount as int,
    );
  }
}

extension $OBVIndicatorCopyWith on OBVIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfOBVIndicator.copyWith(...)` or `instanceOfOBVIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$OBVIndicatorCWProxy get copyWith => _$OBVIndicatorCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OBVIndicator _$OBVIndicatorFromJson(Map<String, dynamic> json) => OBVIndicator(
  zIndex: (json['zIndex'] as num?)?.toInt() ?? 0,
  height: (json['height'] as num).toDouble(),
  padding: json['padding'] == null
      ? defaultSubIndicatorPadding
      : const EdgeInsetsConverter().fromJson(
          json['padding'] as Map<String, dynamic>,
        ),
  calcParam: OBVParam.fromJson(json['calcParam'] as Map<String, dynamic>),
  tipsPadding: const EdgeInsetsConverter().fromJson(
    json['tipsPadding'] as Map<String, dynamic>,
  ),
  tickCount: (json['tickCount'] as num?)?.toInt() ?? defaultSubTickCount,
);

Map<String, dynamic> _$OBVIndicatorToJson(OBVIndicator instance) =>
    <String, dynamic>{
      'height': instance.height,
      'padding': const EdgeInsetsConverter().toJson(instance.padding),
      'zIndex': instance.zIndex,
      'calcParam': instance.calcParam.toJson(),
      'tipsPadding': const EdgeInsetsConverter().toJson(instance.tipsPadding),
      'tickCount': instance.tickCount,
    };
