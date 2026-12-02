// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_ticket_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserTicketSummaryCWProxy {
  AdminUserTicketSummary id(String id);

  AdminUserTicketSummary reference(String reference);

  AdminUserTicketSummary subject(String subject);

  AdminUserTicketSummary status(String status);

  AdminUserTicketSummary createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserTicketSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserTicketSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserTicketSummary call({
    String id,
    String reference,
    String subject,
    String status,
    DateTime createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserTicketSummary.copyWith(...)` or call `instanceOfAdminUserTicketSummary.copyWith.fieldName(value)` for a single field.
class _$AdminUserTicketSummaryCWProxyImpl
    implements _$AdminUserTicketSummaryCWProxy {
  const _$AdminUserTicketSummaryCWProxyImpl(this._value);

  final AdminUserTicketSummary _value;

  @override
  AdminUserTicketSummary id(String id) => call(id: id);

  @override
  AdminUserTicketSummary reference(String reference) =>
      call(reference: reference);

  @override
  AdminUserTicketSummary subject(String subject) => call(subject: subject);

  @override
  AdminUserTicketSummary status(String status) => call(status: status);

  @override
  AdminUserTicketSummary createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserTicketSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserTicketSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserTicketSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? subject = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AdminUserTicketSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as String,
      subject: subject == const $CopyWithPlaceholder() || subject == null
          ? _value.subject
          // ignore: cast_nullable_to_non_nullable
          : subject as String,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $AdminUserTicketSummaryCopyWith on AdminUserTicketSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserTicketSummary.copyWith(...)` or `instanceOfAdminUserTicketSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserTicketSummaryCWProxy get copyWith =>
      _$AdminUserTicketSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserTicketSummary _$AdminUserTicketSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserTicketSummary', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'reference', 'subject', 'status', 'created_at'],
  );
  final val = AdminUserTicketSummary(
    id: $checkedConvert('id', (v) => v as String),
    reference: $checkedConvert('reference', (v) => v as String),
    subject: $checkedConvert('subject', (v) => v as String),
    status: $checkedConvert('status', (v) => v as String),
    createdAt: $checkedConvert(
      'created_at',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'createdAt': 'created_at'});

Map<String, dynamic> _$AdminUserTicketSummaryToJson(
  AdminUserTicketSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'reference': instance.reference,
  'subject': instance.subject,
  'status': instance.status,
  'created_at': instance.createdAt.toIso8601String(),
};
