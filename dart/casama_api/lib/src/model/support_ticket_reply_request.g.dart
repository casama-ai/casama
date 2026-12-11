// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_reply_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketReplyRequestCWProxy {
  SupportTicketReplyRequest body(String body);

  SupportTicketReplyRequest sendEmail(bool? sendEmail);

  SupportTicketReplyRequest close(bool? close);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketReplyRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketReplyRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketReplyRequest call({String body, bool? sendEmail, bool? close});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketReplyRequest.copyWith(...)` or call `instanceOfSupportTicketReplyRequest.copyWith.fieldName(value)` for a single field.
class _$SupportTicketReplyRequestCWProxyImpl
    implements _$SupportTicketReplyRequestCWProxy {
  const _$SupportTicketReplyRequestCWProxyImpl(this._value);

  final SupportTicketReplyRequest _value;

  @override
  SupportTicketReplyRequest body(String body) => call(body: body);

  @override
  SupportTicketReplyRequest sendEmail(bool? sendEmail) =>
      call(sendEmail: sendEmail);

  @override
  SupportTicketReplyRequest close(bool? close) => call(close: close);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketReplyRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketReplyRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketReplyRequest call({
    Object? body = const $CopyWithPlaceholder(),
    Object? sendEmail = const $CopyWithPlaceholder(),
    Object? close = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketReplyRequest(
      body: body == const $CopyWithPlaceholder() || body == null
          ? _value.body
          // ignore: cast_nullable_to_non_nullable
          : body as String,
      sendEmail: sendEmail == const $CopyWithPlaceholder()
          ? _value.sendEmail
          // ignore: cast_nullable_to_non_nullable
          : sendEmail as bool?,
      close: close == const $CopyWithPlaceholder()
          ? _value.close
          // ignore: cast_nullable_to_non_nullable
          : close as bool?,
    );
  }
}

extension $SupportTicketReplyRequestCopyWith on SupportTicketReplyRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketReplyRequest.copyWith(...)` or `instanceOfSupportTicketReplyRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketReplyRequestCWProxy get copyWith =>
      _$SupportTicketReplyRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketReplyRequest _$SupportTicketReplyRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SupportTicketReplyRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['body']);
  final val = SupportTicketReplyRequest(
    body: $checkedConvert('body', (v) => v as String),
    sendEmail: $checkedConvert('send_email', (v) => v as bool? ?? true),
    close: $checkedConvert('close', (v) => v as bool? ?? false),
  );
  return val;
}, fieldKeyMap: const {'sendEmail': 'send_email'});

Map<String, dynamic> _$SupportTicketReplyRequestToJson(
  SupportTicketReplyRequest instance,
) => <String, dynamic>{
  'body': instance.body,
  'send_email': ?instance.sendEmail,
  'close': ?instance.close,
};
