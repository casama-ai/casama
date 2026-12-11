// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_audit_list_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminAuditListCountsCWProxy {
  AdminAuditListCounts owner(int owner);

  AdminAuditListCounts agent(int agent);

  AdminAuditListCounts refused(int refused);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminAuditListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminAuditListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminAuditListCounts call({int owner, int agent, int refused});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminAuditListCounts.copyWith(...)` or call `instanceOfAdminAuditListCounts.copyWith.fieldName(value)` for a single field.
class _$AdminAuditListCountsCWProxyImpl
    implements _$AdminAuditListCountsCWProxy {
  const _$AdminAuditListCountsCWProxyImpl(this._value);

  final AdminAuditListCounts _value;

  @override
  AdminAuditListCounts owner(int owner) => call(owner: owner);

  @override
  AdminAuditListCounts agent(int agent) => call(agent: agent);

  @override
  AdminAuditListCounts refused(int refused) => call(refused: refused);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminAuditListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminAuditListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminAuditListCounts call({
    Object? owner = const $CopyWithPlaceholder(),
    Object? agent = const $CopyWithPlaceholder(),
    Object? refused = const $CopyWithPlaceholder(),
  }) {
    return AdminAuditListCounts(
      owner: owner == const $CopyWithPlaceholder() || owner == null
          ? _value.owner
          // ignore: cast_nullable_to_non_nullable
          : owner as int,
      agent: agent == const $CopyWithPlaceholder() || agent == null
          ? _value.agent
          // ignore: cast_nullable_to_non_nullable
          : agent as int,
      refused: refused == const $CopyWithPlaceholder() || refused == null
          ? _value.refused
          // ignore: cast_nullable_to_non_nullable
          : refused as int,
    );
  }
}

extension $AdminAuditListCountsCopyWith on AdminAuditListCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminAuditListCounts.copyWith(...)` or `instanceOfAdminAuditListCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminAuditListCountsCWProxy get copyWith =>
      _$AdminAuditListCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminAuditListCounts _$AdminAuditListCountsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminAuditListCounts', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['owner', 'agent', 'refused']);
  final val = AdminAuditListCounts(
    owner: $checkedConvert('owner', (v) => (v as num).toInt()),
    agent: $checkedConvert('agent', (v) => (v as num).toInt()),
    refused: $checkedConvert('refused', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminAuditListCountsToJson(
  AdminAuditListCounts instance,
) => <String, dynamic>{
  'owner': instance.owner,
  'agent': instance.agent,
  'refused': instance.refused,
};
