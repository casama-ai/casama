// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_run_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserRunListCWProxy {
  AdminUserRunList items(List<AdminUserRun> items);

  AdminUserRunList total(int total);

  AdminUserRunList hasMore(bool hasMore);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserRunList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserRunList(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserRunList call({List<AdminUserRun> items, int total, bool hasMore});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserRunList.copyWith(...)` or call `instanceOfAdminUserRunList.copyWith.fieldName(value)` for a single field.
class _$AdminUserRunListCWProxyImpl implements _$AdminUserRunListCWProxy {
  const _$AdminUserRunListCWProxyImpl(this._value);

  final AdminUserRunList _value;

  @override
  AdminUserRunList items(List<AdminUserRun> items) => call(items: items);

  @override
  AdminUserRunList total(int total) => call(total: total);

  @override
  AdminUserRunList hasMore(bool hasMore) => call(hasMore: hasMore);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserRunList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserRunList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserRunList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
  }) {
    return AdminUserRunList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminUserRun>,
      total: total == const $CopyWithPlaceholder() || total == null
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int,
      hasMore: hasMore == const $CopyWithPlaceholder() || hasMore == null
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool,
    );
  }
}

extension $AdminUserRunListCopyWith on AdminUserRunList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserRunList.copyWith(...)` or `instanceOfAdminUserRunList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserRunListCWProxy get copyWith => _$AdminUserRunListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserRunList _$AdminUserRunListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUserRunList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items', 'total', 'has_more']);
      final val = AdminUserRunList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AdminUserRun.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num).toInt()),
        hasMore: $checkedConvert('has_more', (v) => v as bool),
      );
      return val;
    }, fieldKeyMap: const {'hasMore': 'has_more'});

Map<String, dynamic> _$AdminUserRunListToJson(AdminUserRunList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'has_more': instance.hasMore,
    };
