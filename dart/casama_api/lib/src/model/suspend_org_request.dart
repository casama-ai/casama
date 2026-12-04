//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'suspend_org_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SuspendOrgRequest {
  /// Returns a new [SuspendOrgRequest] instance.
  SuspendOrgRequest({

    required  this.reason,

     this.notify,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;



      /// Email the workspace's owners and admins that it is suspended (default true). The reason stays internal.
  @JsonKey(
    
    name: r'notify',
    required: false,
    includeIfNull: false,
  )


  final bool? notify;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SuspendOrgRequest &&
      other.reason == reason &&
      other.notify == notify;

    @override
    int get hashCode =>
        reason.hashCode +
        notify.hashCode;

  factory SuspendOrgRequest.fromJson(Map<String, dynamic> json) => _$SuspendOrgRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SuspendOrgRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

