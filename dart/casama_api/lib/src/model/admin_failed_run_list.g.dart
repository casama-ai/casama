// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_failed_run_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminFailedRunListCWProxy {
  AdminFailedRunList items(List<AdminFailedRun> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminFailedRunList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminFailedRunList(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminFailedRunList call({List<AdminFailedRun> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminFailedRunList.copyWith(...)` or call `instanceOfAdminFailedRunList.copyWith.fieldName(value)` for a single field.
class _$AdminFailedRunListCWProxyImpl implements _$AdminFailedRunListCWProxy {
  const _$AdminFailedRunListCWProxyImpl(this._value);

  final AdminFailedRunList _value;

  @override
  AdminFailedRunList items(List<AdminFailedRun> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminFailedRunList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminFailedRunList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminFailedRunList call({Object? items = const $CopyWithPlaceholder()}) {
    return AdminFailedRunList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminFailedRun>,
    );
  }
}

extension $AdminFailedRunListCopyWith on AdminFailedRunList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminFailedRunList.copyWith(...)` or `instanceOfAdminFailedRunList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminFailedRunListCWProxy get copyWith =>
      _$AdminFailedRunListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminFailedRunList _$AdminFailedRunListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminFailedRunList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = AdminFailedRunList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AdminFailedRun.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminFailedRunListToJson(AdminFailedRunList instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
