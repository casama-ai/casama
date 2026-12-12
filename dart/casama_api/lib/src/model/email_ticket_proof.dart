//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'email_ticket_proof.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EmailTicketProof {
  /// Returns a new [EmailTicketProof] instance.
  EmailTicketProof({

    required  this.kind,

     this.token,

     this.challenge,

     this.nonce,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final EmailTicketProofKindEnum kind;



  @JsonKey(
    
    name: r'token',
    required: false,
    includeIfNull: false,
  )


  final String? token;



  @JsonKey(
    
    name: r'challenge',
    required: false,
    includeIfNull: false,
  )


  final String? challenge;



  @JsonKey(
    
    name: r'nonce',
    required: false,
    includeIfNull: false,
  )


  final String? nonce;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EmailTicketProof &&
      other.kind == kind &&
      other.token == token &&
      other.challenge == challenge &&
      other.nonce == nonce;

    @override
    int get hashCode =>
        kind.hashCode +
        token.hashCode +
        challenge.hashCode +
        nonce.hashCode;

  factory EmailTicketProof.fromJson(Map<String, dynamic> json) => _$EmailTicketProofFromJson(json);

  Map<String, dynamic> toJson() => _$EmailTicketProofToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum EmailTicketProofKindEnum {
@JsonValue(r'turnstile')
turnstile(r'turnstile'),
@JsonValue(r'app_check')
appCheck(r'app_check'),
@JsonValue(r'pow')
pow(r'pow');

const EmailTicketProofKindEnum(this.value);

final String value;

@override
String toString() => value;
}


