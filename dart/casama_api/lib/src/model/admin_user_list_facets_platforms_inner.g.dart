// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_list_facets_platforms_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserListFacetsPlatformsInnerCWProxy {
  AdminUserListFacetsPlatformsInner key(String key);

  AdminUserListFacetsPlatformsInner count(int count);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserListFacetsPlatformsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserListFacetsPlatformsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserListFacetsPlatformsInner call({String key, int count});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserListFacetsPlatformsInner.copyWith(...)` or call `instanceOfAdminUserListFacetsPlatformsInner.copyWith.fieldName(value)` for a single field.
class _$AdminUserListFacetsPlatformsInnerCWProxyImpl
    implements _$AdminUserListFacetsPlatformsInnerCWProxy {
  const _$AdminUserListFacetsPlatformsInnerCWProxyImpl(this._value);

  final AdminUserListFacetsPlatformsInner _value;

  @override
  AdminUserListFacetsPlatformsInner key(String key) => call(key: key);

  @override
  AdminUserListFacetsPlatformsInner count(int count) => call(count: count);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserListFacetsPlatformsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserListFacetsPlatformsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserListFacetsPlatformsInner call({
    Object? key = const $CopyWithPlaceholder(),
    Object? count = const $CopyWithPlaceholder(),
  }) {
    return AdminUserListFacetsPlatformsInner(
      key: key == const $CopyWithPlaceholder() || key == null
          ? _value.key
          // ignore: cast_nullable_to_non_nullable
          : key as String,
      count: count == const $CopyWithPlaceholder() || count == null
          ? _value.count
          // ignore: cast_nullable_to_non_nullable
          : count as int,
    );
  }
}

extension $AdminUserListFacetsPlatformsInnerCopyWith
    on AdminUserListFacetsPlatformsInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserListFacetsPlatformsInner.copyWith(...)` or `instanceOfAdminUserListFacetsPlatformsInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserListFacetsPlatformsInnerCWProxy get copyWith =>
      _$AdminUserListFacetsPlatformsInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserListFacetsPlatformsInner _$AdminUserListFacetsPlatformsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserListFacetsPlatformsInner', json, (
  $checkedConvert,
) {
  $checkKeys(json, requiredKeys: const ['key', 'count']);
  final val = AdminUserListFacetsPlatformsInner(
    key: $checkedConvert('key', (v) => v as String),
    count: $checkedConvert('count', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminUserListFacetsPlatformsInnerToJson(
  AdminUserListFacetsPlatformsInner instance,
) => <String, dynamic>{'key': instance.key, 'count': instance.count};
