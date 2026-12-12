// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_ticket_proof.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EmailTicketProofCWProxy {
  EmailTicketProof kind(EmailTicketProofKindEnum kind);

  EmailTicketProof token(String? token);

  EmailTicketProof challenge(String? challenge);

  EmailTicketProof nonce(String? nonce);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EmailTicketProof(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EmailTicketProof(...).copyWith(id: 12, name: "My name")
  /// ```
  EmailTicketProof call({
    EmailTicketProofKindEnum kind,
    String? token,
    String? challenge,
    String? nonce,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEmailTicketProof.copyWith(...)` or call `instanceOfEmailTicketProof.copyWith.fieldName(value)` for a single field.
class _$EmailTicketProofCWProxyImpl implements _$EmailTicketProofCWProxy {
  const _$EmailTicketProofCWProxyImpl(this._value);

  final EmailTicketProof _value;

  @override
  EmailTicketProof kind(EmailTicketProofKindEnum kind) => call(kind: kind);

  @override
  EmailTicketProof token(String? token) => call(token: token);

  @override
  EmailTicketProof challenge(String? challenge) => call(challenge: challenge);

  @override
  EmailTicketProof nonce(String? nonce) => call(nonce: nonce);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EmailTicketProof(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EmailTicketProof(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EmailTicketProof call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? token = const $CopyWithPlaceholder(),
    Object? challenge = const $CopyWithPlaceholder(),
    Object? nonce = const $CopyWithPlaceholder(),
  }) {
    return EmailTicketProof(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as EmailTicketProofKindEnum,
      token: token == const $CopyWithPlaceholder()
          ? _value.token
          // ignore: cast_nullable_to_non_nullable
          : token as String?,
      challenge: challenge == const $CopyWithPlaceholder()
          ? _value.challenge
          // ignore: cast_nullable_to_non_nullable
          : challenge as String?,
      nonce: nonce == const $CopyWithPlaceholder()
          ? _value.nonce
          // ignore: cast_nullable_to_non_nullable
          : nonce as String?,
    );
  }
}

extension $EmailTicketProofCopyWith on EmailTicketProof {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEmailTicketProof.copyWith(...)` or `instanceOfEmailTicketProof.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EmailTicketProofCWProxy get copyWith => _$EmailTicketProofCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailTicketProof _$EmailTicketProofFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EmailTicketProof', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['kind']);
      final val = EmailTicketProof(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$EmailTicketProofKindEnumEnumMap, v),
        ),
        token: $checkedConvert('token', (v) => v as String?),
        challenge: $checkedConvert('challenge', (v) => v as String?),
        nonce: $checkedConvert('nonce', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$EmailTicketProofToJson(EmailTicketProof instance) =>
    <String, dynamic>{
      'kind': _$EmailTicketProofKindEnumEnumMap[instance.kind]!,
      'token': ?instance.token,
      'challenge': ?instance.challenge,
      'nonce': ?instance.nonce,
    };

const _$EmailTicketProofKindEnumEnumMap = {
  EmailTicketProofKindEnum.turnstile: 'turnstile',
  EmailTicketProofKindEnum.appCheck: 'app_check',
  EmailTicketProofKindEnum.pow: 'pow',
};
