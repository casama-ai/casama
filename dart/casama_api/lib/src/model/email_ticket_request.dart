//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/email_ticket_proof.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'email_ticket_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EmailTicketRequest {
  /// Returns a new [EmailTicketRequest] instance.
  EmailTicketRequest({

    required  this.email,

    required  this.kind,

     this.proof,

     this.source_,
  });

  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: false,
  )


  final String email;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final EmailTicketRequestKindEnum kind;



  @JsonKey(
    
    name: r'proof',
    required: false,
    includeIfNull: false,
  )


  final EmailTicketProof? proof;



  @JsonKey(
    
    name: r'source',
    required: false,
    includeIfNull: false,
  )


  final EmailTicketRequestSource_Enum? source_;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EmailTicketRequest &&
      other.email == email &&
      other.kind == kind &&
      other.proof == proof &&
      other.source_ == source_;

    @override
    int get hashCode =>
        email.hashCode +
        kind.hashCode +
        proof.hashCode +
        source_.hashCode;

  factory EmailTicketRequest.fromJson(Map<String, dynamic> json) => _$EmailTicketRequestFromJson(json);

  Map<String, dynamic> toJson() => _$EmailTicketRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum EmailTicketRequestKindEnum {
@JsonValue(r'sign_in')
signIn(r'sign_in'),
@JsonValue(r'reset')
reset(r'reset'),
@JsonValue(r'confirm')
confirm(r'confirm');

const EmailTicketRequestKindEnum(this.value);

final String value;

@override
String toString() => value;
}



enum EmailTicketRequestSource_Enum {
@JsonValue(r'sign_in')
signIn(r'sign_in'),
@JsonValue(r'forgot_password')
forgotPassword(r'forgot_password'),
@JsonValue(r'invite')
invite(r'invite'),
@JsonValue(r'admin_gate')
adminGate(r'admin_gate'),
@JsonValue(r'domain_buying')
domainBuying(r'domain_buying'),
@JsonValue(r'extension')
extension_(r'extension'),
@JsonValue(r'cli')
cli(r'cli'),
@JsonValue(r'sdk')
sdk(r'sdk'),
@JsonValue(r'selfhost_license')
selfhostLicense(r'selfhost_license'),
@JsonValue(r'other')
other(r'other');

const EmailTicketRequestSource_Enum(this.value);

final String value;

@override
String toString() => value;
}


