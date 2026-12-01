// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ema.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EMAIndicatorCWProxy {
  EMAIndicator zIndex(int zIndex);

  EMAIndicator height(double height);

  EMAIndicator padding(EdgeInsets padding);

  EMAIndicator calcParam(EmaParam calcParam);

  EMAIndicator tipsPadding(EdgeInsets tipsPadding);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `EMAIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EMAIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  EMAIndicator call({
    int zIndex,
    double height,
    EdgeInsets padding,
    EmaParam calcParam,
    EdgeInsets tipsPadding,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEMAIndicator.copyWith(...)` or call `instanceOfEMAIndicator.copyWith.fieldName(value)` for a single field.
class _$EMAIndicatorCWProxyImpl implements _$EMAIndicatorCWProxy {
  const _$EMAIndicatorCWProxyImpl(this._value);

  final EMAIndicator _value;

  @override
  EMAIndicator zIndex(int zIndex) => call(zIndex: zIndex);

  @override
  EMAIndicator height(double height) => call(height: height);

  @override
  EMAIndicator padding(EdgeInsets padding) => call(padding: padding);

  @override
  EMAIndicator calcParam(EmaParam calcParam) => call(calcParam: calcParam);

  @override
  EMAIndicator tipsPadding(EdgeInsets tipsPadding) =>
      call(tipsPadding: tipsPadding);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `EMAIndicator(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EMAIndicator(...).copyWith(id: 12, name: "My name")
  /// ```
  EMAIndicator call({
    Object? zIndex = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? padding = const $CopyWithPlaceholder(),
    Object? calcParam = const $CopyWithPlaceholder(),
    Object? tipsPadding = const $CopyWithPlaceholder(),
  }) {
    return EMAIndicator(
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
          : calcParam as EmaParam,
      tipsPadding:
          tipsPadding == const $CopyWithPlaceholder() || tipsPadding == null
          ? _value.tipsPadding
          // ignore: cast_nullable_to_non_nullable
          : tipsPadding as EdgeInsets,
    );
  }
}

extension $EMAIndicatorCopyWith on EMAIndicator {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEMAIndicator.copyWith(...)` or `instanceOfEMAIndicator.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EMAIndicatorCWProxy get copyWith => _$EMAIndicatorCWProxyImpl(this);
}
