// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_audit_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminAuditListCWProxy {
  AdminAuditList items(List<AdminAuditEntry> items);

  AdminAuditList total(int total);

  AdminAuditList hasMore(bool hasMore);

  AdminAuditList counts(AdminAuditListCounts counts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminAuditList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminAuditList(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminAuditList call({
    List<AdminAuditEntry> items,
    int total,
    bool hasMore,
    AdminAuditListCounts counts,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminAuditList.copyWith(...)` or call `instanceOfAdminAuditList.copyWith.fieldName(value)` for a single field.
class _$AdminAuditListCWProxyImpl implements _$AdminAuditListCWProxy {
  const _$AdminAuditListCWProxyImpl(this._value);

  final AdminAuditList _value;

  @override
  AdminAuditList items(List<AdminAuditEntry> items) => call(items: items);

  @override
  AdminAuditList total(int total) => call(total: total);

  @override
  AdminAuditList hasMore(bool hasMore) => call(hasMore: hasMore);

  @override
  AdminAuditList counts(AdminAuditListCounts counts) => call(counts: counts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminAuditList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminAuditList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminAuditList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
    Object? counts = const $CopyWithPlaceholder(),
  }) {
    return AdminAuditList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminAuditEntry>,
      total: total == const $CopyWithPlaceholder() || total == null
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int,
      hasMore: hasMore == const $CopyWithPlaceholder() || hasMore == null
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool,
      counts: counts == const $CopyWithPlaceholder() || counts == null
          ? _value.counts
          // ignore: cast_nullable_to_non_nullable
          : counts as AdminAuditListCounts,
    );
  }
}

extension $AdminAuditListCopyWith on AdminAuditList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminAuditList.copyWith(...)` or `instanceOfAdminAuditList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminAuditListCWProxy get copyWith => _$AdminAuditListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminAuditList _$AdminAuditListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminAuditList', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['items', 'total', 'has_more', 'counts'],
      );
      final val = AdminAuditList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AdminAuditEntry.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num).toInt()),
        hasMore: $checkedConvert('has_more', (v) => v as bool),
        counts: $checkedConvert(
          'counts',
          (v) => AdminAuditListCounts.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'hasMore': 'has_more'});

Map<String, dynamic> _$AdminAuditListToJson(AdminAuditList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'has_more': instance.hasMore,
      'counts': instance.counts.toJson(),
    };
