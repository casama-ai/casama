// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_ticket_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EmailTicketRequestCWProxy {
  EmailTicketRequest email(String email);

  EmailTicketRequest kind(EmailTicketRequestKindEnum kind);

  EmailTicketRequest proof(EmailTicketProof? proof);

  EmailTicketRequest source_(EmailTicketRequestSource_Enum? source_);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EmailTicketRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EmailTicketRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  EmailTicketRequest call({
    String email,
    EmailTicketRequestKindEnum kind,
    EmailTicketProof? proof,
    EmailTicketRequestSource_Enum? source_,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEmailTicketRequest.copyWith(...)` or call `instanceOfEmailTicketRequest.copyWith.fieldName(value)` for a single field.
class _$EmailTicketRequestCWProxyImpl implements _$EmailTicketRequestCWProxy {
  const _$EmailTicketRequestCWProxyImpl(this._value);

  final EmailTicketRequest _value;

  @override
  EmailTicketRequest email(String email) => call(email: email);

  @override
  EmailTicketRequest kind(EmailTicketRequestKindEnum kind) => call(kind: kind);

  @override
  EmailTicketRequest proof(EmailTicketProof? proof) => call(proof: proof);

  @override
  EmailTicketRequest source_(EmailTicketRequestSource_Enum? source_) =>
      call(source_: source_);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EmailTicketRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EmailTicketRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EmailTicketRequest call({
    Object? email = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? proof = const $CopyWithPlaceholder(),
    Object? source_ = const $CopyWithPlaceholder(),
  }) {
    return EmailTicketRequest(
      email: email == const $CopyWithPlaceholder() || email == null
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as EmailTicketRequestKindEnum,
      proof: proof == const $CopyWithPlaceholder()
          ? _value.proof
          // ignore: cast_nullable_to_non_nullable
          : proof as EmailTicketProof?,
      source_: source_ == const $CopyWithPlaceholder()
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as EmailTicketRequestSource_Enum?,
    );
  }
}

extension $EmailTicketRequestCopyWith on EmailTicketRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEmailTicketRequest.copyWith(...)` or `instanceOfEmailTicketRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EmailTicketRequestCWProxy get copyWith =>
      _$EmailTicketRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmailTicketRequest _$EmailTicketRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EmailTicketRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['email', 'kind']);
      final val = EmailTicketRequest(
        email: $checkedConvert('email', (v) => v as String),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$EmailTicketRequestKindEnumEnumMap, v),
        ),
        proof: $checkedConvert(
          'proof',
          (v) => v == null
              ? null
              : EmailTicketProof.fromJson(v as Map<String, dynamic>),
        ),
        source_: $checkedConvert(
          'source',
          (v) => $enumDecodeNullable(_$EmailTicketRequestSource_EnumEnumMap, v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$EmailTicketRequestToJson(EmailTicketRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'kind': _$EmailTicketRequestKindEnumEnumMap[instance.kind]!,
      'proof': ?instance.proof?.toJson(),
      'source': ?_$EmailTicketRequestSource_EnumEnumMap[instance.source_],
    };

const _$EmailTicketRequestKindEnumEnumMap = {
  EmailTicketRequestKindEnum.signIn: 'sign_in',
  EmailTicketRequestKindEnum.reset: 'reset',
  EmailTicketRequestKindEnum.confirm: 'confirm',
};

const _$EmailTicketRequestSource_EnumEnumMap = {
  EmailTicketRequestSource_Enum.signIn: 'sign_in',
  EmailTicketRequestSource_Enum.forgotPassword: 'forgot_password',
  EmailTicketRequestSource_Enum.invite: 'invite',
  EmailTicketRequestSource_Enum.adminGate: 'admin_gate',
  EmailTicketRequestSource_Enum.domainBuying: 'domain_buying',
  EmailTicketRequestSource_Enum.extension_: 'extension',
  EmailTicketRequestSource_Enum.cli: 'cli',
  EmailTicketRequestSource_Enum.sdk: 'sdk',
  EmailTicketRequestSource_Enum.selfhostLicense: 'selfhost_license',
  EmailTicketRequestSource_Enum.other: 'other',
};
