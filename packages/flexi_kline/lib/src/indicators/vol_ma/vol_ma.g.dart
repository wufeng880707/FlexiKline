// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vol_ma.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VolMaIndicatorCWProxy {
  VolMaIndicator zIndex(int zIndex);

  VolMaIndicator height(double height);

  VolMaIndicator padding(EdgeInsets padding);

  VolMaIndicator calcParam(VolMaParam calcParam);

  VolMaIndicator tipsPadding(EdgeInsets tipsPadding);

  VolMaIndicator ticksCount(int ticksCount);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMaIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMaIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMaIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    VolMaParam calcParam,
    EdgeInsets tipsPadding,
    int ticksCount,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVolMaIndicator.copyWith(...)` or call `instanceOfVolMaIndicator.copyWith.fieldName(value)` for a single field.
class _$VolMaIndicatorCWProxyImpl implements _$VolMaIndicatorCWProxy {
  const _$VolMaIndicatorCWProxyImpl(this._value);

  final VolMaIndicator _value;

  @override
  VolMaIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  VolMaIndicator height(double height) => call(height: height);

  @override
  VolMaIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  VolMaIndicator calcParam(VolMaParam calcParam) => call(calcParam: calcParam);

  @override
  VolMaIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  VolMaIndicator ticksCount(int ticksCount) => call(ticksCount: ticksCount);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `VolMaIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VolMaIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  VolMaIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
    Object? ticksCount = const $CopyWithPlaceholder(),
  }) {
    return VolMaIndicator(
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
          : calcParam as VolMaParam,
      tipsPadding:
          tipsPadding == const $CopyWithPlaceholder() || tipsPadding == null
          ? _value.tipsPadding
          // ignore: cast_nullable_to_non_nullable
          : tipsPadding as EdgeInsets,
      ticksCount:
          ticksCount == const $CopyWithPlaceholder() || ticksCount == null
          ? _value.ticksCount
          // ignore: cast_nullable_to_non_nullable
          : ticksCount as int,
    );
  }
}

extension $VolMaIndicatorCopyWith on VolMaIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVolMaIndicator.copyWith(...)` or `instanceOfVolMaIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VolMaIndicatorCWProxy get copyWith => _$VolMaIndicatorCWProxyImpl(this);
}
