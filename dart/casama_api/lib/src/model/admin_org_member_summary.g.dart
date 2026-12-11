// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_member_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgMemberSummaryCWProxy {
  AdminOrgMemberSummary userId(String userId);

  AdminOrgMemberSummary email(String? email);

  AdminOrgMemberSummary displayName(String? displayName);

  AdminOrgMemberSummary role(String role);

  AdminOrgMemberSummary lastActiveAt(DateTime? lastActiveAt);

  AdminOrgMemberSummary joinedAt(DateTime? joinedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgMemberSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgMemberSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgMemberSummary call({
    String userId,
    String? email,
    String? displayName,
    String role,
    DateTime? lastActiveAt,
    DateTime? joinedAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgMemberSummary.copyWith(...)` or call `instanceOfAdminOrgMemberSummary.copyWith.fieldName(value)` for a single field.
class _$AdminOrgMemberSummaryCWProxyImpl
    implements _$AdminOrgMemberSummaryCWProxy {
  const _$AdminOrgMemberSummaryCWProxyImpl(this._value);

  final AdminOrgMemberSummary _value;

  @override
  AdminOrgMemberSummary userId(String userId) => call(userId: userId);

  @override
  AdminOrgMemberSummary email(String? email) => call(email: email);

  @override
  AdminOrgMemberSummary displayName(String? displayName) =>
      call(displayName: displayName);

  @override
  AdminOrgMemberSummary role(String role) => call(role: role);

  @override
  AdminOrgMemberSummary lastActiveAt(DateTime? lastActiveAt) =>
      call(lastActiveAt: lastActiveAt);

  @override
  AdminOrgMemberSummary joinedAt(DateTime? joinedAt) =>
      call(joinedAt: joinedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgMemberSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgMemberSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgMemberSummary call({
    Object? userId = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? displayName = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? lastActiveAt = const $CopyWithPlaceholder(),
    Object? joinedAt = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgMemberSummary(
      userId: userId == const $CopyWithPlaceholder() || userId == null
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as String,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      displayName: displayName == const $CopyWithPlaceholder()
          ? _value.displayName
          // ignore: cast_nullable_to_non_nullable
          : displayName as String?,
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as String,
      lastActiveAt: lastActiveAt == const $CopyWithPlaceholder()
          ? _value.lastActiveAt
          // ignore: cast_nullable_to_non_nullable
          : lastActiveAt as DateTime?,
      joinedAt: joinedAt == const $CopyWithPlaceholder()
          ? _value.joinedAt
          // ignore: cast_nullable_to_non_nullable
          : joinedAt as DateTime?,
    );
  }
}

extension $AdminOrgMemberSummaryCopyWith on AdminOrgMemberSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgMemberSummary.copyWith(...)` or `instanceOfAdminOrgMemberSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgMemberSummaryCWProxy get copyWith =>
      _$AdminOrgMemberSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgMemberSummary _$AdminOrgMemberSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminOrgMemberSummary',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'user_id',
        'email',
        'display_name',
        'role',
        'last_active_at',
      ],
    );
    final val = AdminOrgMemberSummary(
      userId: $checkedConvert('user_id', (v) => v as String),
      email: $checkedConvert('email', (v) => v as String?),
      displayName: $checkedConvert('display_name', (v) => v as String?),
      role: $checkedConvert('role', (v) => v as String),
      lastActiveAt: $checkedConvert(
        'last_active_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      joinedAt: $checkedConvert(
        'joined_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'userId': 'user_id',
    'displayName': 'display_name',
    'lastActiveAt': 'last_active_at',
    'joinedAt': 'joined_at',
  },
);

Map<String, dynamic> _$AdminOrgMemberSummaryToJson(
  AdminOrgMemberSummary instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'email': instance.email,
  'display_name': instance.displayName,
  'role': instance.role,
  'last_active_at': instance.lastActiveAt?.toIso8601String(),
  'joined_at': ?instance.joinedAt?.toIso8601String(),
};
