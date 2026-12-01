// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sar.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SARIndicatorCWProxy {
  SARIndicator zIndex(int zIndex);

  SARIndicator height(double height);

  SARIndicator padding(EdgeInsets padding);

  SARIndicator calcParam(SARParam calcParam);

  SARIndicator tipsPadding(EdgeInsets tipsPadding);

  SARIndicator tickCount(int tickCount);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  SARIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    SARParam calcParam,
    EdgeInsets tipsPadding,
    int tickCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSARIndicator.copyWith(...)` or call `instanceOfSARIndicator.copyWith.fieldName(value)` for a single field.
class _$SARIndicatorCWProxyImpl implements _$SARIndicatorCWProxy {
  const _$SARIndicatorCWProxyImpl(this._value);

  final SARIndicator _value;

  @override
  SARIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  SARIndicator height(double height) => call(height: height);

  @override
  SARIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  SARIndicator calcParam(SARParam calcParam) => call(calcParam: calcParam);

  @override
  SARIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  SARIndicator tickCount(int tickCount) => call(tickCount: tickCount);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SARIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SARIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  SARIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
    Object? tickCount = const $CopyWithPlaceholder(),
  }) {
    return SARIndicator(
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
          : calcParam as SARParam,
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

extension $SARIndicatorCopyWith on SARIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSARIndicator.copyWith(...)` or `instanceOfSARIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SARIndicatorCWProxy get copyWith => _$SARIndicatorCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SARIndicator _$SARIndicatorFromJson(Map<String, dynamic> json) => SARIndicator(
  zIndex: (json['zIndex'] as num?)?.toInt() ?? 0,
  height: (json['height'] as num).toDouble(),
  padding: json['padding'] == null
      ? defaultMainIndicatorPadding
      : const EdgeInsetsConverter().fromJson(
          json['padding'] as Map<String, dynamic>,
        ),
  calcParam: json['calcParam'] == null
      ? const SARParam()
      : SARParam.fromJson(json['calcParam'] as Map<String, dynamic>),
  tipsPadding: const EdgeInsetsConverter().fromJson(
    json['tipsPadding'] as Map<String, dynamic>,
  ),
  tickCount: (json['tickCount'] as num?)?.toInt() ?? defaultSubTickCount,
);

Map<String, dynamic> _$SARIndicatorToJson(SARIndicator instance) =>
    <String, dynamic>{
      'height': instance.height,
      'padding': const EdgeInsetsConverter().toJson(instance.padding),
      'zIndex': instance.zIndex,
      'calcParam': instance.calcParam.toJson(),
      'tipsPadding': const EdgeInsetsConverter().toJson(instance.tipsPadding),
      'tickCount': instance.tickCount,
    };
