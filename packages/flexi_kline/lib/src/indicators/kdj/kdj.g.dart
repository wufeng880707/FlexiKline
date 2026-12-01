// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kdj.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$KDJIndicatorCWProxy {
  KDJIndicator zIndex(int zIndex);

  KDJIndicator height(double height);

  KDJIndicator padding(EdgeInsets padding);

  KDJIndicator calcParam(KDJParam calcParam);

  KDJIndicator tipsPadding(EdgeInsets tipsPadding);

  KDJIndicator tickCount(int tickCount);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    KDJParam calcParam,
    EdgeInsets tipsPadding,
    int tickCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfKDJIndicator.copyWith(...)` or call `instanceOfKDJIndicator.copyWith.fieldName(value)` for a single field.
class _$KDJIndicatorCWProxyImpl implements _$KDJIndicatorCWProxy {
  const _$KDJIndicatorCWProxyImpl(this._value);

  final KDJIndicator _value;

  @override
  KDJIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  KDJIndicator height(double height) => call(height: height);

  @override
  KDJIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  KDJIndicator calcParam(KDJParam calcParam) => call(calcParam: calcParam);

  @override
  KDJIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  KDJIndicator tickCount(int tickCount) => call(tickCount: tickCount);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `KDJIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// KDJIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  KDJIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
    Object? tickCount = const $CopyWithPlaceholder(),
  }) {
    return KDJIndicator(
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
          : calcParam as KDJParam,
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

extension $KDJIndicatorCopyWith on KDJIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfKDJIndicator.copyWith(...)` or `instanceOfKDJIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$KDJIndicatorCWProxy get copyWith => _$KDJIndicatorCWProxyImpl(this);
}
