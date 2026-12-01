// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cci.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CCIIndicatorCWProxy {
  CCIIndicator zIndex(int zIndex);

  CCIIndicator height(double height);

  CCIIndicator padding(EdgeInsets padding);

  CCIIndicator calcParam(CCIParam calcParam);

  CCIIndicator tipsPadding(EdgeInsets tipsPadding);

  CCIIndicator tickCount(int tickCount);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    CCIParam calcParam,
    EdgeInsets tipsPadding,
    int tickCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCCIIndicator.copyWith(...)` or call `instanceOfCCIIndicator.copyWith.fieldName(value)` for a single field.
class _$CCIIndicatorCWProxyImpl implements _$CCIIndicatorCWProxy {
  const _$CCIIndicatorCWProxyImpl(this._value);

  final CCIIndicator _value;

  @override
  CCIIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  CCIIndicator height(double height) => call(height: height);

  @override
  CCIIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  CCIIndicator calcParam(CCIParam calcParam) => call(calcParam: calcParam);

  @override
  CCIIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  CCIIndicator tickCount(int tickCount) => call(tickCount: tickCount);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `CCIIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CCIIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  CCIIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
    Object? tickCount = const $CopyWithPlaceholder(),
  }) {
    return CCIIndicator(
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
          : calcParam as CCIParam,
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

extension $CCIIndicatorCopyWith on CCIIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCCIIndicator.copyWith(...)` or `instanceOfCCIIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CCIIndicatorCWProxy get copyWith => _$CCIIndicatorCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CCIIndicator _$CCIIndicatorFromJson(Map<String, dynamic> json) => CCIIndicator(
  zIndex: (json['zIndex'] as num?)?.toInt() ?? 0,
  height: (json['height'] as num).toDouble(),
  padding: json['padding'] == null
      ? defaultSubIndicatorPadding
      : const EdgeInsetsConverter().fromJson(
          json['padding'] as Map<String, dynamic>,
        ),
  calcParam: CCIParam.fromJson(json['calcParam'] as Map<String, dynamic>),
  tipsPadding: const EdgeInsetsConverter().fromJson(
    json['tipsPadding'] as Map<String, dynamic>,
  ),
  tickCount: (json['tickCount'] as num?)?.toInt() ?? defaultSubTickCount,
);

Map<String, dynamic> _$CCIIndicatorToJson(CCIIndicator instance) =>
    <String, dynamic>{
      'height': instance.height,
      'padding': const EdgeInsetsConverter().toJson(instance.padding),
      'zIndex': instance.zIndex,
      'calcParam': instance.calcParam.toJson(),
      'tipsPadding': const EdgeInsetsConverter().toJson(instance.tipsPadding),
      'tickCount': instance.tickCount,
    };
