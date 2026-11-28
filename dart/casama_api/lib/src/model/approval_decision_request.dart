//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/approval_decision_request_bundle.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'approval_decision_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApprovalDecisionRequest {
  /// Returns a new [ApprovalDecisionRequest] instance.
  ApprovalDecisionRequest({

    required  this.decision,

     this.alwaysAllow,

     this.bundle,

     this.surface,
  });

  @JsonKey(
    
    name: r'decision',
    required: true,
    includeIfNull: false,
  )


  final ApprovalDecisionRequestDecisionEnum decision;



      /// Always allow this tool for this bot
  @JsonKey(
    
    name: r'always_allow',
    required: false,
    includeIfNull: false,
  )


  final bool? alwaysAllow;



  @JsonKey(
    
    name: r'bundle',
    required: false,
    includeIfNull: false,
  )


  final ApprovalDecisionRequestBundle? bundle;



      /// Where the person answered (analytics)
  @JsonKey(
    
    name: r'surface',
    required: false,
    includeIfNull: false,
  )


  final ApprovalDecisionRequestSurfaceEnum? surface;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ApprovalDecisionRequest &&
      other.decision == decision &&
      other.alwaysAllow == alwaysAllow &&
      other.bundle == bundle &&
      other.surface == surface;

    @override
    int get hashCode =>
        decision.hashCode +
        alwaysAllow.hashCode +
        bundle.hashCode +
        surface.hashCode;

  factory ApprovalDecisionRequest.fromJson(Map<String, dynamic> json) => _$ApprovalDecisionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovalDecisionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum ApprovalDecisionRequestDecisionEnum {
@JsonValue(r'approved')
approved(r'approved'),
@JsonValue(r'denied')
denied(r'denied');

const ApprovalDecisionRequestDecisionEnum(this.value);

final String value;

@override
String toString() => value;
}


/// Where the person answered (analytics)
enum ApprovalDecisionRequestSurfaceEnum {
    /// Where the person answered (analytics)
@JsonValue(r'card')
card(r'card'),
    /// Where the person answered (analytics)
@JsonValue(r'plain_card')
plainCard(r'plain_card'),
    /// Where the person answered (analytics)
@JsonValue(r'inbox')
inbox(r'inbox');

const ApprovalDecisionRequestSurfaceEnum(this.value);

final String value;

@override
String toString() => value;
}


