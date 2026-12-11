// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_domains_domain_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminDomainsDomainCountsCWProxy {
  AdminDomainsDomainCounts all(int all);

  AdminDomainsDomainCounts live(int live);

  AdminDomainsDomainCounts suspended(int suspended);

  AdminDomainsDomainCounts expiring(int expiring);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminDomainsDomainCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminDomainsDomainCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminDomainsDomainCounts call({
    int all,
    int live,
    int suspended,
    int expiring,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminDomainsDomainCounts.copyWith(...)` or call `instanceOfAdminDomainsDomainCounts.copyWith.fieldName(value)` for a single field.
class _$AdminDomainsDomainCountsCWProxyImpl
    implements _$AdminDomainsDomainCountsCWProxy {
  const _$AdminDomainsDomainCountsCWProxyImpl(this._value);

  final AdminDomainsDomainCounts _value;

  @override
  AdminDomainsDomainCounts all(int all) => call(all: all);

  @override
  AdminDomainsDomainCounts live(int live) => call(live: live);

  @override
  AdminDomainsDomainCounts suspended(int suspended) =>
      call(suspended: suspended);

  @override
  AdminDomainsDomainCounts expiring(int expiring) => call(expiring: expiring);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminDomainsDomainCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminDomainsDomainCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminDomainsDomainCounts call({
    Object? all = const $CopyWithPlaceholder(),
    Object? live = const $CopyWithPlaceholder(),
    Object? suspended = const $CopyWithPlaceholder(),
    Object? expiring = const $CopyWithPlaceholder(),
  }) {
    return AdminDomainsDomainCounts(
      all: all == const $CopyWithPlaceholder() || all == null
          ? _value.all
          // ignore: cast_nullable_to_non_nullable
          : all as int,
      live: live == const $CopyWithPlaceholder() || live == null
          ? _value.live
          // ignore: cast_nullable_to_non_nullable
          : live as int,
      suspended: suspended == const $CopyWithPlaceholder() || suspended == null
          ? _value.suspended
          // ignore: cast_nullable_to_non_nullable
          : suspended as int,
      expiring: expiring == const $CopyWithPlaceholder() || expiring == null
          ? _value.expiring
          // ignore: cast_nullable_to_non_nullable
          : expiring as int,
    );
  }
}

extension $AdminDomainsDomainCountsCopyWith on AdminDomainsDomainCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminDomainsDomainCounts.copyWith(...)` or `instanceOfAdminDomainsDomainCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminDomainsDomainCountsCWProxy get copyWith =>
      _$AdminDomainsDomainCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminDomainsDomainCounts _$AdminDomainsDomainCountsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminDomainsDomainCounts', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['all', 'live', 'suspended', 'expiring'],
  );
  final val = AdminDomainsDomainCounts(
    all: $checkedConvert('all', (v) => (v as num).toInt()),
    live: $checkedConvert('live', (v) => (v as num).toInt()),
    suspended: $checkedConvert('suspended', (v) => (v as num).toInt()),
    expiring: $checkedConvert('expiring', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminDomainsDomainCountsToJson(
  AdminDomainsDomainCounts instance,
) => <String, dynamic>{
  'all': instance.all,
  'live': instance.live,
  'suspended': instance.suspended,
  'expiring': instance.expiring,
};
