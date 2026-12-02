// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_reset_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserResetSummaryCWProxy {
  AdminUserResetSummary id(String id);

  AdminUserResetSummary orgId(String orgId);

  AdminUserResetSummary action(String action);

  AdminUserResetSummary createdAt(DateTime createdAt);

  AdminUserResetSummary detail(String? detail);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserResetSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserResetSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserResetSummary call({
    String id,
    String orgId,
    String action,
    DateTime createdAt,
    String? detail,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserResetSummary.copyWith(...)` or call `instanceOfAdminUserResetSummary.copyWith.fieldName(value)` for a single field.
class _$AdminUserResetSummaryCWProxyImpl
    implements _$AdminUserResetSummaryCWProxy {
  const _$AdminUserResetSummaryCWProxyImpl(this._value);

  final AdminUserResetSummary _value;

  @override
  AdminUserResetSummary id(String id) => call(id: id);

  @override
  AdminUserResetSummary orgId(String orgId) => call(orgId: orgId);

  @override
  AdminUserResetSummary action(String action) => call(action: action);

  @override
  AdminUserResetSummary createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  @override
  AdminUserResetSummary detail(String? detail) => call(detail: detail);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserResetSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserResetSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserResetSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? orgId = const $CopyWithPlaceholder(),
    Object? action = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? detail = const $CopyWithPlaceholder(),
  }) {
    return AdminUserResetSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      orgId: orgId == const $CopyWithPlaceholder() || orgId == null
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String,
      action: action == const $CopyWithPlaceholder() || action == null
          ? _value.action
          // ignore: cast_nullable_to_non_nullable
          : action as String,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      detail: detail == const $CopyWithPlaceholder()
          ? _value.detail
          // ignore: cast_nullable_to_non_nullable
          : detail as String?,
    );
  }
}

extension $AdminUserResetSummaryCopyWith on AdminUserResetSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserResetSummary.copyWith(...)` or `instanceOfAdminUserResetSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserResetSummaryCWProxy get copyWith =>
      _$AdminUserResetSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserResetSummary _$AdminUserResetSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserResetSummary', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'org_id', 'action', 'created_at', 'detail'],
  );
  final val = AdminUserResetSummary(
    id: $checkedConvert('id', (v) => v as String),
    orgId: $checkedConvert('org_id', (v) => v as String),
    action: $checkedConvert('action', (v) => v as String),
    createdAt: $checkedConvert(
      'created_at',
      (v) => DateTime.parse(v as String),
    ),
    detail: $checkedConvert('detail', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'orgId': 'org_id', 'createdAt': 'created_at'});

Map<String, dynamic> _$AdminUserResetSummaryToJson(
  AdminUserResetSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'org_id': instance.orgId,
  'action': instance.action,
  'created_at': instance.createdAt.toIso8601String(),
  'detail': instance.detail,
};
