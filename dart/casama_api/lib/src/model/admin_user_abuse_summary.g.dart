// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_abuse_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserAbuseSummaryCWProxy {
  AdminUserAbuseSummary id(String id);

  AdminUserAbuseSummary kind(String kind);

  AdminUserAbuseSummary action(String? action);

  AdminUserAbuseSummary createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserAbuseSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserAbuseSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserAbuseSummary call({
    String id,
    String kind,
    String? action,
    DateTime createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserAbuseSummary.copyWith(...)` or call `instanceOfAdminUserAbuseSummary.copyWith.fieldName(value)` for a single field.
class _$AdminUserAbuseSummaryCWProxyImpl
    implements _$AdminUserAbuseSummaryCWProxy {
  const _$AdminUserAbuseSummaryCWProxyImpl(this._value);

  final AdminUserAbuseSummary _value;

  @override
  AdminUserAbuseSummary id(String id) => call(id: id);

  @override
  AdminUserAbuseSummary kind(String kind) => call(kind: kind);

  @override
  AdminUserAbuseSummary action(String? action) => call(action: action);

  @override
  AdminUserAbuseSummary createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserAbuseSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserAbuseSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserAbuseSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? action = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AdminUserAbuseSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as String,
      action: action == const $CopyWithPlaceholder()
          ? _value.action
          // ignore: cast_nullable_to_non_nullable
          : action as String?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $AdminUserAbuseSummaryCopyWith on AdminUserAbuseSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserAbuseSummary.copyWith(...)` or `instanceOfAdminUserAbuseSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserAbuseSummaryCWProxy get copyWith =>
      _$AdminUserAbuseSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserAbuseSummary _$AdminUserAbuseSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserAbuseSummary', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'kind', 'action', 'created_at']);
  final val = AdminUserAbuseSummary(
    id: $checkedConvert('id', (v) => v as String),
    kind: $checkedConvert('kind', (v) => v as String),
    action: $checkedConvert('action', (v) => v as String?),
    createdAt: $checkedConvert(
      'created_at',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'createdAt': 'created_at'});

Map<String, dynamic> _$AdminUserAbuseSummaryToJson(
  AdminUserAbuseSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'action': instance.action,
  'created_at': instance.createdAt.toIso8601String(),
};
