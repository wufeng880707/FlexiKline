// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ma.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MAIndicatorCWProxy {
  MAIndicator zIndex(int zIndex);

  MAIndicator height(double height);

  MAIndicator padding(EdgeInsets padding);

  MAIndicator calcParam(MaParam calcParam);

  MAIndicator tipsPadding(EdgeInsets tipsPadding);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MAIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MAIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  MAIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    MaParam calcParam,
    EdgeInsets tipsPadding,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMAIndicator.copyWith(...)` or call `instanceOfMAIndicator.copyWith.fieldName(value)` for a single field.
class _$MAIndicatorCWProxyImpl implements _$MAIndicatorCWProxy {
  const _$MAIndicatorCWProxyImpl(this._value);

  final MAIndicator _value;

  @override
  MAIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  MAIndicator height(double height) => call(height: height);

  @override
  MAIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  MAIndicator calcParam(MaParam calcParam) => call(calcParam: calcParam);

  @override
  MAIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MAIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MAIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  MAIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
  }) {
    return MAIndicator(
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
          : calcParam as MaParam,
      tipsPadding:
          tipsPadding == const $CopyWithPlaceholder() || tipsPadding == null
          ? _value.tipsPadding
          // ignore: cast_nullable_to_non_nullable
          : tipsPadding as EdgeInsets,
    );
  }
}

extension $MAIndicatorCopyWith on MAIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMAIndicator.copyWith(...)` or `instanceOfMAIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MAIndicatorCWProxy get copyWith => _$MAIndicatorCWProxyImpl(this);
}
