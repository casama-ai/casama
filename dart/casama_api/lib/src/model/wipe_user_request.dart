//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wipe_user_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WipeUserRequest {
  /// Returns a new [WipeUserRequest] instance.
  WipeUserRequest({

    required  this.confirmEmail,

     this.resetEligibility,

     this.allowPaid,
  });

  @JsonKey(
    
    name: r'confirm_email',
    required: true,
    includeIfNull: false,
  )


  final String confirmEmail;



  @JsonKey(
    
    name: r'reset_eligibility',
    required: false,
    includeIfNull: false,
  )


  final bool? resetEligibility;



  @JsonKey(
    
    name: r'allow_paid',
    required: false,
    includeIfNull: false,
  )


  final bool? allowPaid;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WipeUserRequest &&
      other.confirmEmail == confirmEmail &&
      other.resetEligibility == resetEligibility &&
      other.allowPaid == allowPaid;

    @override
    int get hashCode =>
        confirmEmail.hashCode +
        resetEligibility.hashCode +
        allowPaid.hashCode;

  factory WipeUserRequest.fromJson(Map<String, dynamic> json) => _$WipeUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WipeUserRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

