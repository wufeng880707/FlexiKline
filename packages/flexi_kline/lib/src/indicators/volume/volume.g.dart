// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VolumeIndicatorCWProxy {
  VolumeIndicator zIndex(int zIndex);

  VolumeIndicator height(double height);

  VolumeIndicator padding(EdgeInsets padding);

  VolumeIndicator calcParam(VolumeParam calcParam);

  VolumeIndicator tipsPadding(EdgeInsets tipsPadding);

  VolumeIndicator tickCount(int tickCount);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    VolumeParam calcParam,
    EdgeInsets tipsPadding,
    int tickCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolumeIndicator.copyWith(...)` or call `instanceOfVolumeIndicator.copyWith.fieldName(value)` for a single field.
class _$VolumeIndicatorCWProxyImpl implements _$VolumeIndicatorCWProxy {
  const _$VolumeIndicatorCWProxyImpl(this._value);

  final VolumeIndicator _value;

  @override
  VolumeIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  VolumeIndicator height(double height) => call(height: height);

  @override
  VolumeIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  VolumeIndicator calcParam(VolumeParam calcParam) =>
      call(calcParam: calcParam);

  @override
  VolumeIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  VolumeIndicator tickCount(int tickCount) => call(tickCount: tickCount);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolumeIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolumeIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  VolumeIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
    Object? tickCount = const $CopyWithPlaceholder(),
  }) {
    return VolumeIndicator(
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
          : calcParam as VolumeParam,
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

extension $VolumeIndicatorCopyWith on VolumeIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolumeIndicator.copyWith(...)` or `instanceOfVolumeIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolumeIndicatorCWProxy get copyWith => _$VolumeIndicatorCWProxyImpl(this);
}
