// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_detail.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketDetailCWProxy {
  SupportTicketDetail reference(String reference);

  SupportTicketDetail topic(String topic);

  SupportTicketDetail subject(String subject);

  SupportTicketDetail status(SupportTicketDetailStatusEnum status);

  SupportTicketDetail userEmail(String? userEmail);

  SupportTicketDetail orgId(String? orgId);

  SupportTicketDetail orgName(String? orgName);

  SupportTicketDetail createdAt(DateTime createdAt);

  SupportTicketDetail closedAt(DateTime? closedAt);

  SupportTicketDetail userId(String? userId);

  SupportTicketDetail firstReplyAt(DateTime? firstReplyAt);

  SupportTicketDetail replyCount(int? replyCount);

  SupportTicketDetail message(String? message);

  SupportTicketDetail replies(List<SupportTicketReply> replies);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketDetail(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketDetail(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketDetail call({
    String reference,
    String topic,
    String subject,
    SupportTicketDetailStatusEnum status,
    String? userEmail,
    String? orgId,
    String? orgName,
    DateTime createdAt,
    DateTime? closedAt,
    String? userId,
    DateTime? firstReplyAt,
    int? replyCount,
    String? message,
    List<SupportTicketReply> replies,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketDetail.copyWith(...)` or call `instanceOfSupportTicketDetail.copyWith.fieldName(value)` for a single field.
class _$SupportTicketDetailCWProxyImpl implements _$SupportTicketDetailCWProxy {
  const _$SupportTicketDetailCWProxyImpl(this._value);

  final SupportTicketDetail _value;

  @override
  SupportTicketDetail reference(String reference) => call(reference: reference);

  @override
  SupportTicketDetail topic(String topic) => call(topic: topic);

  @override
  SupportTicketDetail subject(String subject) => call(subject: subject);

  @override
  SupportTicketDetail status(SupportTicketDetailStatusEnum status) =>
      call(status: status);

  @override
  SupportTicketDetail userEmail(String? userEmail) =>
      call(userEmail: userEmail);

  @override
  SupportTicketDetail orgId(String? orgId) => call(orgId: orgId);

  @override
  SupportTicketDetail orgName(String? orgName) => call(orgName: orgName);

  @override
  SupportTicketDetail createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  @override
  SupportTicketDetail closedAt(DateTime? closedAt) => call(closedAt: closedAt);

  @override
  SupportTicketDetail userId(String? userId) => call(userId: userId);

  @override
  SupportTicketDetail firstReplyAt(DateTime? firstReplyAt) =>
      call(firstReplyAt: firstReplyAt);

  @override
  SupportTicketDetail replyCount(int? replyCount) =>
      call(replyCount: replyCount);

  @override
  SupportTicketDetail message(String? message) => call(message: message);

  @override
  SupportTicketDetail replies(List<SupportTicketReply> replies) =>
      call(replies: replies);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketDetail(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketDetail(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketDetail call({
    Object? reference = const $CopyWithPlaceholder(),
    Object? topic = const $CopyWithPlaceholder(),
    Object? subject = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? userEmail = const $CopyWithPlaceholder(),
    Object? orgId = const $CopyWithPlaceholder(),
    Object? orgName = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? closedAt = const $CopyWithPlaceholder(),
    Object? userId = const $CopyWithPlaceholder(),
    Object? firstReplyAt = const $CopyWithPlaceholder(),
    Object? replyCount = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? replies = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketDetail(
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as String,
      topic: topic == const $CopyWithPlaceholder() || topic == null
          ? _value.topic
          // ignore: cast_nullable_to_non_nullable
          : topic as String,
      subject: subject == const $CopyWithPlaceholder() || subject == null
          ? _value.subject
          // ignore: cast_nullable_to_non_nullable
          : subject as String,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as SupportTicketDetailStatusEnum,
      userEmail: userEmail == const $CopyWithPlaceholder()
          ? _value.userEmail
          // ignore: cast_nullable_to_non_nullable
          : userEmail as String?,
      orgId: orgId == const $CopyWithPlaceholder()
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String?,
      orgName: orgName == const $CopyWithPlaceholder()
          ? _value.orgName
          // ignore: cast_nullable_to_non_nullable
          : orgName as String?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      closedAt: closedAt == const $CopyWithPlaceholder()
          ? _value.closedAt
          // ignore: cast_nullable_to_non_nullable
          : closedAt as DateTime?,
      userId: userId == const $CopyWithPlaceholder()
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as String?,
      firstReplyAt: firstReplyAt == const $CopyWithPlaceholder()
          ? _value.firstReplyAt
          // ignore: cast_nullable_to_non_nullable
          : firstReplyAt as DateTime?,
      replyCount: replyCount == const $CopyWithPlaceholder()
          ? _value.replyCount
          // ignore: cast_nullable_to_non_nullable
          : replyCount as int?,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      replies: replies == const $CopyWithPlaceholder() || replies == null
          ? _value.replies
          // ignore: cast_nullable_to_non_nullable
          : replies as List<SupportTicketReply>,
    );
  }
}

extension $SupportTicketDetailCopyWith on SupportTicketDetail {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketDetail.copyWith(...)` or `instanceOfSupportTicketDetail.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketDetailCWProxy get copyWith =>
      _$SupportTicketDetailCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketDetail _$SupportTicketDetailFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SupportTicketDetail',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'reference',
        'topic',
        'subject',
        'status',
        'user_email',
        'org_id',
        'org_name',
        'created_at',
        'closed_at',
        'message',
        'replies',
      ],
    );
    final val = SupportTicketDetail(
      reference: $checkedConvert('reference', (v) => v as String),
      topic: $checkedConvert('topic', (v) => v as String),
      subject: $checkedConvert('subject', (v) => v as String),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$SupportTicketDetailStatusEnumEnumMap, v),
      ),
      userEmail: $checkedConvert('user_email', (v) => v as String?),
      orgId: $checkedConvert('org_id', (v) => v as String?),
      orgName: $checkedConvert('org_name', (v) => v as String?),
      createdAt: $checkedConvert(
        'created_at',
        (v) => DateTime.parse(v as String),
      ),
      closedAt: $checkedConvert(
        'closed_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      userId: $checkedConvert('user_id', (v) => v as String?),
      firstReplyAt: $checkedConvert(
        'first_reply_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      replyCount: $checkedConvert('reply_count', (v) => (v as num?)?.toInt()),
      message: $checkedConvert('message', (v) => v as String?),
      replies: $checkedConvert(
        'replies',
        (v) => (v as List<dynamic>)
            .map((e) => SupportTicketReply.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'userEmail': 'user_email',
    'orgId': 'org_id',
    'orgName': 'org_name',
    'createdAt': 'created_at',
    'closedAt': 'closed_at',
    'userId': 'user_id',
    'firstReplyAt': 'first_reply_at',
    'replyCount': 'reply_count',
  },
);

Map<String, dynamic> _$SupportTicketDetailToJson(
  SupportTicketDetail instance,
) => <String, dynamic>{
  'reference': instance.reference,
  'topic': instance.topic,
  'subject': instance.subject,
  'status': _$SupportTicketDetailStatusEnumEnumMap[instance.status]!,
  'user_email': instance.userEmail,
  'org_id': instance.orgId,
  'org_name': instance.orgName,
  'created_at': instance.createdAt.toIso8601String(),
  'closed_at': instance.closedAt?.toIso8601String(),
  'user_id': ?instance.userId,
  'first_reply_at': ?instance.firstReplyAt?.toIso8601String(),
  'reply_count': ?instance.replyCount,
  'message': instance.message,
  'replies': instance.replies.map((e) => e.toJson()).toList(),
};

const _$SupportTicketDetailStatusEnumEnumMap = {
  SupportTicketDetailStatusEnum.open: 'open',
  SupportTicketDetailStatusEnum.closed: 'closed',
};
