//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_abuse_override_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreateAbuseOverrideRequest {
  /// Returns a new [CreateAbuseOverrideRequest] instance.
  CreateAbuseOverrideRequest({

    required  this.kind,

    required  this.target,

     this.cap,

     this.note,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final CreateAbuseOverrideRequestKindEnum kind;



  @JsonKey(
    
    name: r'target',
    required: true,
    includeIfNull: false,
  )


  final String target;



          // minimum: 0
          // maximum: 10000
  @JsonKey(
    
    name: r'cap',
    required: false,
    includeIfNull: false,
  )


  final int? cap;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreateAbuseOverrideRequest &&
      other.kind == kind &&
      other.target == target &&
      other.cap == cap &&
      other.note == note;

    @override
    int get hashCode =>
        kind.hashCode +
        target.hashCode +
        (cap == null ? 0 : cap.hashCode) +
        note.hashCode;

  factory CreateAbuseOverrideRequest.fromJson(Map<String, dynamic> json) => _$CreateAbuseOverrideRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateAbuseOverrideRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum CreateAbuseOverrideRequestKindEnum {
@JsonValue(r'allow_domain')
allowDomain(r'allow_domain'),
@JsonValue(r'allow_user')
allowUser(r'allow_user'),
@JsonValue(r'block_domain')
blockDomain(r'block_domain'),
@JsonValue(r'hold_user_free')
holdUserFree(r'hold_user_free');

const CreateAbuseOverrideRequestKindEnum(this.value);

final String value;

@override
String toString() => value;
}


