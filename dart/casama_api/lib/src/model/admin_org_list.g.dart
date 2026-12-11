// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgListCWProxy {
  AdminOrgList items(List<AdminOrg> items);

  AdminOrgList total(int? total);

  AdminOrgList hasMore(bool? hasMore);

  AdminOrgList counts(AdminOrgListCounts? counts);

  AdminOrgList totals(AdminOrgListTotals? totals);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgList(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgList call({
    List<AdminOrg> items,
    int? total,
    bool? hasMore,
    AdminOrgListCounts? counts,
    AdminOrgListTotals? totals,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgList.copyWith(...)` or call `instanceOfAdminOrgList.copyWith.fieldName(value)` for a single field.
class _$AdminOrgListCWProxyImpl implements _$AdminOrgListCWProxy {
  const _$AdminOrgListCWProxyImpl(this._value);

  final AdminOrgList _value;

  @override
  AdminOrgList items(List<AdminOrg> items) => call(items: items);

  @override
  AdminOrgList total(int? total) => call(total: total);

  @override
  AdminOrgList hasMore(bool? hasMore) => call(hasMore: hasMore);

  @override
  AdminOrgList counts(AdminOrgListCounts? counts) => call(counts: counts);

  @override
  AdminOrgList totals(AdminOrgListTotals? totals) => call(totals: totals);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
    Object? counts = const $CopyWithPlaceholder(),
    Object? totals = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminOrg>,
      total: total == const $CopyWithPlaceholder()
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int?,
      hasMore: hasMore == const $CopyWithPlaceholder()
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool?,
      counts: counts == const $CopyWithPlaceholder()
          ? _value.counts
          // ignore: cast_nullable_to_non_nullable
          : counts as AdminOrgListCounts?,
      totals: totals == const $CopyWithPlaceholder()
          ? _value.totals
          // ignore: cast_nullable_to_non_nullable
          : totals as AdminOrgListTotals?,
    );
  }
}

extension $AdminOrgListCopyWith on AdminOrgList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgList.copyWith(...)` or `instanceOfAdminOrgList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgListCWProxy get copyWith => _$AdminOrgListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgList _$AdminOrgListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminOrgList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = AdminOrgList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AdminOrg.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
        hasMore: $checkedConvert('has_more', (v) => v as bool?),
        counts: $checkedConvert(
          'counts',
          (v) => v == null
              ? null
              : AdminOrgListCounts.fromJson(v as Map<String, dynamic>),
        ),
        totals: $checkedConvert(
          'totals',
          (v) => v == null
              ? null
              : AdminOrgListTotals.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'hasMore': 'has_more'});

Map<String, dynamic> _$AdminOrgListToJson(AdminOrgList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': ?instance.total,
      'has_more': ?instance.hasMore,
      'counts': ?instance.counts?.toJson(),
      'totals': ?instance.totals?.toJson(),
    };
