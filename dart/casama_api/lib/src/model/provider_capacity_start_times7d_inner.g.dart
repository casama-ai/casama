// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_capacity_start_times7d_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProviderCapacityStartTimes7dInnerCWProxy {
  ProviderCapacityStartTimes7dInner provider(String provider);

  ProviderCapacityStartTimes7dInner count(int count);

  ProviderCapacityStartTimes7dInner p50Ms(int p50Ms);

  ProviderCapacityStartTimes7dInner p90Ms(int p90Ms);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacityStartTimes7dInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacityStartTimes7dInner(...).copyWith(id: 12, name: "My name")
  /// ```
  ProviderCapacityStartTimes7dInner call({
    String provider,
    int count,
    int p50Ms,
    int p90Ms,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProviderCapacityStartTimes7dInner.copyWith(...)` or call `instanceOfProviderCapacityStartTimes7dInner.copyWith.fieldName(value)` for a single field.
class _$ProviderCapacityStartTimes7dInnerCWProxyImpl
    implements _$ProviderCapacityStartTimes7dInnerCWProxy {
  const _$ProviderCapacityStartTimes7dInnerCWProxyImpl(this._value);

  final ProviderCapacityStartTimes7dInner _value;

  @override
  ProviderCapacityStartTimes7dInner provider(String provider) =>
      call(provider: provider);

  @override
  ProviderCapacityStartTimes7dInner count(int count) => call(count: count);

  @override
  ProviderCapacityStartTimes7dInner p50Ms(int p50Ms) => call(p50Ms: p50Ms);

  @override
  ProviderCapacityStartTimes7dInner p90Ms(int p90Ms) => call(p90Ms: p90Ms);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacityStartTimes7dInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacityStartTimes7dInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProviderCapacityStartTimes7dInner call({
    Object? provider = const $CopyWithPlaceholder(),
    Object? count = const $CopyWithPlaceholder(),
    Object? p50Ms = const $CopyWithPlaceholder(),
    Object? p90Ms = const $CopyWithPlaceholder(),
  }) {
    return ProviderCapacityStartTimes7dInner(
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String,
      count: count == const $CopyWithPlaceholder() || count == null
          ? _value.count
          // ignore: cast_nullable_to_non_nullable
          : count as int,
      p50Ms: p50Ms == const $CopyWithPlaceholder() || p50Ms == null
          ? _value.p50Ms
          // ignore: cast_nullable_to_non_nullable
          : p50Ms as int,
      p90Ms: p90Ms == const $CopyWithPlaceholder() || p90Ms == null
          ? _value.p90Ms
          // ignore: cast_nullable_to_non_nullable
          : p90Ms as int,
    );
  }
}

extension $ProviderCapacityStartTimes7dInnerCopyWith
    on ProviderCapacityStartTimes7dInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProviderCapacityStartTimes7dInner.copyWith(...)` or `instanceOfProviderCapacityStartTimes7dInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProviderCapacityStartTimes7dInnerCWProxy get copyWith =>
      _$ProviderCapacityStartTimes7dInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderCapacityStartTimes7dInner _$ProviderCapacityStartTimes7dInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProviderCapacityStartTimes7dInner', json, (
  $checkedConvert,
) {
  $checkKeys(
    json,
    requiredKeys: const ['provider', 'count', 'p50_ms', 'p90_ms'],
  );
  final val = ProviderCapacityStartTimes7dInner(
    provider: $checkedConvert('provider', (v) => v as String),
    count: $checkedConvert('count', (v) => (v as num).toInt()),
    p50Ms: $checkedConvert('p50_ms', (v) => (v as num).toInt()),
    p90Ms: $checkedConvert('p90_ms', (v) => (v as num).toInt()),
  );
  return val;
}, fieldKeyMap: const {'p50Ms': 'p50_ms', 'p90Ms': 'p90_ms'});

Map<String, dynamic> _$ProviderCapacityStartTimes7dInnerToJson(
  ProviderCapacityStartTimes7dInner instance,
) => <String, dynamic>{
  'provider': instance.provider,
  'count': instance.count,
  'p50_ms': instance.p50Ms,
  'p90_ms': instance.p90Ms,
};
