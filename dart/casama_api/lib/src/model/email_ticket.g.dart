// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_ticket.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EmailTicketCWProxy {
  EmailTicket ticket(String ticket);

  EmailTicket expiresAt(String expiresAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EmailTicket(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EmailTicket(...).copyWith(id: 12, name: "My name")
  /// ```
  EmailTicket call({String ticket, String expiresAt});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEmailTicket.copyWith(...)` or call `instanceOfEmailTicket.copyWith.fieldName(value)` for a single field.
class _$EmailTicketCWProxyImpl implements _$EmailTicketCWProxy {
  const _$EmailTicketCWProxyImpl(this._value);

  final EmailTicket _value;

  @override
  EmailTicket ticket(String ticket) => call(ticket: ticket);

  @override
  EmailTicket expiresAt(String expiresAt) => call(expiresAt: expiresAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EmailTicket(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EmailTicket(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EmailTicket call({
    Object? ticket = const $CopyWithPlaceholder(),
    Object? expiresAt = const $CopyWithPlaceholder(),
  }) {
    return EmailTicket(
      ticket: ticket == const $CopyWithPlaceholder() || ticket == null
          ? _value.ticket
          // ignore: cast_nullable_to_non_nullable
          : ticket as String,
      expiresAt: expiresAt == const $CopyWithPlaceholder() || expiresAt == null
          ? _value.expiresAt
          // ignore: cast_nullable_to_non_nullable
          : expiresAt as String,
    );
  }
}

extension $EmailTicketCopyWith on EmailTicket {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEmailTicket.copyWith(...)` or `instanceOfEmailTicket.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EmailTicketCWProxy get copyWith => _$EmailTicketCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailTicket _$EmailTicketFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EmailTicket', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['ticket', 'expires_at']);
      final val = EmailTicket(
        ticket: $checkedConvert('ticket', (v) => v as String),
        expiresAt: $checkedConvert('expires_at', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'expiresAt': 'expires_at'});

Map<String, dynamic> _$EmailTicketToJson(EmailTicket instance) =>
    <String, dynamic>{
      'ticket': instance.ticket,
      'expires_at': instance.expiresAt,
    };
