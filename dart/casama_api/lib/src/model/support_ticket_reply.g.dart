// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_reply.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketReplyCWProxy {
  SupportTicketReply id(String id);

  SupportTicketReply body(String body);

  SupportTicketReply emailed(bool emailed);

  SupportTicketReply authorEmail(String? authorEmail);

  SupportTicketReply createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketReply(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketReply(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketReply call({
    String id,
    String body,
    bool emailed,
    String? authorEmail,
    DateTime createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketReply.copyWith(...)` or call `instanceOfSupportTicketReply.copyWith.fieldName(value)` for a single field.
class _$SupportTicketReplyCWProxyImpl implements _$SupportTicketReplyCWProxy {
  const _$SupportTicketReplyCWProxyImpl(this._value);

  final SupportTicketReply _value;

  @override
  SupportTicketReply id(String id) => call(id: id);

  @override
  SupportTicketReply body(String body) => call(body: body);

  @override
  SupportTicketReply emailed(bool emailed) => call(emailed: emailed);

  @override
  SupportTicketReply authorEmail(String? authorEmail) =>
      call(authorEmail: authorEmail);

  @override
  SupportTicketReply createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketReply(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketReply(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketReply call({
    Object? id = const $CopyWithPlaceholder(),
    Object? body = const $CopyWithPlaceholder(),
    Object? emailed = const $CopyWithPlaceholder(),
    Object? authorEmail = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketReply(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      body: body == const $CopyWithPlaceholder() || body == null
          ? _value.body
          // ignore: cast_nullable_to_non_nullable
          : body as String,
      emailed: emailed == const $CopyWithPlaceholder() || emailed == null
          ? _value.emailed
          // ignore: cast_nullable_to_non_nullable
          : emailed as bool,
      authorEmail: authorEmail == const $CopyWithPlaceholder()
          ? _value.authorEmail
          // ignore: cast_nullable_to_non_nullable
          : authorEmail as String?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $SupportTicketReplyCopyWith on SupportTicketReply {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketReply.copyWith(...)` or `instanceOfSupportTicketReply.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketReplyCWProxy get copyWith =>
      _$SupportTicketReplyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketReply _$SupportTicketReplyFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'SupportTicketReply',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'body',
            'emailed',
            'author_email',
            'created_at',
          ],
        );
        final val = SupportTicketReply(
          id: $checkedConvert('id', (v) => v as String),
          body: $checkedConvert('body', (v) => v as String),
          emailed: $checkedConvert('emailed', (v) => v as bool),
          authorEmail: $checkedConvert('author_email', (v) => v as String?),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'authorEmail': 'author_email',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$SupportTicketReplyToJson(SupportTicketReply instance) =>
    <String, dynamic>{
      'id': instance.id,
      'body': instance.body,
      'emailed': instance.emailed,
      'author_email': instance.authorEmail,
      'created_at': instance.createdAt.toIso8601String(),
    };
