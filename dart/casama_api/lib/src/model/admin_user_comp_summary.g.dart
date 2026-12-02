// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_comp_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserCompSummaryCWProxy {
  AdminUserCompSummary id(String id);

  AdminUserCompSummary orgId(String orgId);

  AdminUserCompSummary planCode(String planCode);

  AdminUserCompSummary endsAt(DateTime endsAt);

  AdminUserCompSummary endedAt(DateTime? endedAt);

  AdminUserCompSummary note(String? note);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserCompSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserCompSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserCompSummary call({
    String id,
    String orgId,
    String planCode,
    DateTime endsAt,
    DateTime? endedAt,
    String? note,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserCompSummary.copyWith(...)` or call `instanceOfAdminUserCompSummary.copyWith.fieldName(value)` for a single field.
class _$AdminUserCompSummaryCWProxyImpl
    implements _$AdminUserCompSummaryCWProxy {
  const _$AdminUserCompSummaryCWProxyImpl(this._value);

  final AdminUserCompSummary _value;

  @override
  AdminUserCompSummary id(String id) => call(id: id);

  @override
  AdminUserCompSummary orgId(String orgId) => call(orgId: orgId);

  @override
  AdminUserCompSummary planCode(String planCode) => call(planCode: planCode);

  @override
  AdminUserCompSummary endsAt(DateTime endsAt) => call(endsAt: endsAt);

  @override
  AdminUserCompSummary endedAt(DateTime? endedAt) => call(endedAt: endedAt);

  @override
  AdminUserCompSummary note(String? note) => call(note: note);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserCompSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserCompSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserCompSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? orgId = const $CopyWithPlaceholder(),
    Object? planCode = const $CopyWithPlaceholder(),
    Object? endsAt = const $CopyWithPlaceholder(),
    Object? endedAt = const $CopyWithPlaceholder(),
    Object? note = const $CopyWithPlaceholder(),
  }) {
    return AdminUserCompSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      orgId: orgId == const $CopyWithPlaceholder() || orgId == null
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String,
      planCode: planCode == const $CopyWithPlaceholder() || planCode == null
          ? _value.planCode
          // ignore: cast_nullable_to_non_nullable
          : planCode as String,
      endsAt: endsAt == const $CopyWithPlaceholder() || endsAt == null
          ? _value.endsAt
          // ignore: cast_nullable_to_non_nullable
          : endsAt as DateTime,
      endedAt: endedAt == const $CopyWithPlaceholder()
          ? _value.endedAt
          // ignore: cast_nullable_to_non_nullable
          : endedAt as DateTime?,
      note: note == const $CopyWithPlaceholder()
          ? _value.note
          // ignore: cast_nullable_to_non_nullable
          : note as String?,
    );
  }
}

extension $AdminUserCompSummaryCopyWith on AdminUserCompSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserCompSummary.copyWith(...)` or `instanceOfAdminUserCompSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserCompSummaryCWProxy get copyWith =>
      _$AdminUserCompSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserCompSummary _$AdminUserCompSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminUserCompSummary',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'org_id',
        'plan_code',
        'ends_at',
        'ended_at',
        'note',
      ],
    );
    final val = AdminUserCompSummary(
      id: $checkedConvert('id', (v) => v as String),
      orgId: $checkedConvert('org_id', (v) => v as String),
      planCode: $checkedConvert('plan_code', (v) => v as String),
      endsAt: $checkedConvert('ends_at', (v) => DateTime.parse(v as String)),
      endedAt: $checkedConvert(
        'ended_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      note: $checkedConvert('note', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'orgId': 'org_id',
    'planCode': 'plan_code',
    'endsAt': 'ends_at',
    'endedAt': 'ended_at',
  },
);

Map<String, dynamic> _$AdminUserCompSummaryToJson(
  AdminUserCompSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'org_id': instance.orgId,
  'plan_code': instance.planCode,
  'ends_at': instance.endsAt.toIso8601String(),
  'ended_at': instance.endedAt?.toIso8601String(),
  'note': instance.note,
};
