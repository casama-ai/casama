// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_capacity_refusals24h_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProviderCapacityRefusals24hInnerCWProxy {
  ProviderCapacityRefusals24hInner reason(String reason);

  ProviderCapacityRefusals24hInner result(String result);

  ProviderCapacityRefusals24hInner count(int count);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacityRefusals24hInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacityRefusals24hInner(...).copyWith(id: 12, name: "My name")
  /// ```
  ProviderCapacityRefusals24hInner call({
    String reason,
    String result,
    int count,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProviderCapacityRefusals24hInner.copyWith(...)` or call `instanceOfProviderCapacityRefusals24hInner.copyWith.fieldName(value)` for a single field.
class _$ProviderCapacityRefusals24hInnerCWProxyImpl
    implements _$ProviderCapacityRefusals24hInnerCWProxy {
  const _$ProviderCapacityRefusals24hInnerCWProxyImpl(this._value);

  final ProviderCapacityRefusals24hInner _value;

  @override
  ProviderCapacityRefusals24hInner reason(String reason) =>
      call(reason: reason);

  @override
  ProviderCapacityRefusals24hInner result(String result) =>
      call(result: result);

  @override
  ProviderCapacityRefusals24hInner count(int count) => call(count: count);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacityRefusals24hInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacityRefusals24hInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProviderCapacityRefusals24hInner call({
    Object? reason = const $CopyWithPlaceholder(),
    Object? result = const $CopyWithPlaceholder(),
    Object? count = const $CopyWithPlaceholder(),
  }) {
    return ProviderCapacityRefusals24hInner(
      reason: reason == const $CopyWithPlaceholder() || reason == null
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String,
      result: result == const $CopyWithPlaceholder() || result == null
          ? _value.result
          // ignore: cast_nullable_to_non_nullable
          : result as String,
      count: count == const $CopyWithPlaceholder() || count == null
          ? _value.count
          // ignore: cast_nullable_to_non_nullable
          : count as int,
    );
  }
}

extension $ProviderCapacityRefusals24hInnerCopyWith
    on ProviderCapacityRefusals24hInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProviderCapacityRefusals24hInner.copyWith(...)` or `instanceOfProviderCapacityRefusals24hInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProviderCapacityRefusals24hInnerCWProxy get copyWith =>
      _$ProviderCapacityRefusals24hInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderCapacityRefusals24hInner _$ProviderCapacityRefusals24hInnerFromJson(
  Map<String, dynamic> json,
) =>
    $checkedCreate('ProviderCapacityRefusals24hInner', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason', 'result', 'count']);
      final val = ProviderCapacityRefusals24hInner(
        reason: $checkedConvert('reason', (v) => v as String),
        result: $checkedConvert('result', (v) => v as String),
        count: $checkedConvert('count', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ProviderCapacityRefusals24hInnerToJson(
  ProviderCapacityRefusals24hInner instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'result': instance.result,
  'count': instance.count,
};
