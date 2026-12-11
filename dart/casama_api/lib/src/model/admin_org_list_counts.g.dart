// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_list_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgListCountsCWProxy {
  AdminOrgListCounts all(int all);

  AdminOrgListCounts quotas(int quotas);

  AdminOrgListCounts nearCap(int nearCap);

  AdminOrgListCounts suspended(int suspended);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgListCounts call({int all, int quotas, int nearCap, int suspended});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgListCounts.copyWith(...)` or call `instanceOfAdminOrgListCounts.copyWith.fieldName(value)` for a single field.
class _$AdminOrgListCountsCWProxyImpl implements _$AdminOrgListCountsCWProxy {
  const _$AdminOrgListCountsCWProxyImpl(this._value);

  final AdminOrgListCounts _value;

  @override
  AdminOrgListCounts all(int all) => call(all: all);

  @override
  AdminOrgListCounts quotas(int quotas) => call(quotas: quotas);

  @override
  AdminOrgListCounts nearCap(int nearCap) => call(nearCap: nearCap);

  @override
  AdminOrgListCounts suspended(int suspended) => call(suspended: suspended);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgListCounts call({
    Object? all = const $CopyWithPlaceholder(),
    Object? quotas = const $CopyWithPlaceholder(),
    Object? nearCap = const $CopyWithPlaceholder(),
    Object? suspended = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgListCounts(
      all: all == const $CopyWithPlaceholder() || all == null
          ? _value.all
          // ignore: cast_nullable_to_non_nullable
          : all as int,
      quotas: quotas == const $CopyWithPlaceholder() || quotas == null
          ? _value.quotas
          // ignore: cast_nullable_to_non_nullable
          : quotas as int,
      nearCap: nearCap == const $CopyWithPlaceholder() || nearCap == null
          ? _value.nearCap
          // ignore: cast_nullable_to_non_nullable
          : nearCap as int,
      suspended: suspended == const $CopyWithPlaceholder() || suspended == null
          ? _value.suspended
          // ignore: cast_nullable_to_non_nullable
          : suspended as int,
    );
  }
}

extension $AdminOrgListCountsCopyWith on AdminOrgListCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgListCounts.copyWith(...)` or `instanceOfAdminOrgListCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgListCountsCWProxy get copyWith =>
      _$AdminOrgListCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgListCounts _$AdminOrgListCountsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminOrgListCounts', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['all', 'quotas', 'near_cap', 'suspended'],
      );
      final val = AdminOrgListCounts(
        all: $checkedConvert('all', (v) => (v as num).toInt()),
        quotas: $checkedConvert('quotas', (v) => (v as num).toInt()),
        nearCap: $checkedConvert('near_cap', (v) => (v as num).toInt()),
        suspended: $checkedConvert('suspended', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'nearCap': 'near_cap'});

Map<String, dynamic> _$AdminOrgListCountsToJson(AdminOrgListCounts instance) =>
    <String, dynamic>{
      'all': instance.all,
      'quotas': instance.quotas,
      'near_cap': instance.nearCap,
      'suspended': instance.suspended,
    };
