//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_cluster_action_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseClusterActionRequest {
  /// Returns a new [AbuseClusterActionRequest] instance.
  AbuseClusterActionRequest({

    required  this.action,

     this.note,

     this.notify,
  });

  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: false,
  )


  final AbuseClusterActionRequestActionEnum action;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



      /// Email the affected people about a hold or suspension (default false: a quiet action).
  @JsonKey(
    
    name: r'notify',
    required: false,
    includeIfNull: false,
  )


  final bool? notify;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseClusterActionRequest &&
      other.action == action &&
      other.note == note &&
      other.notify == notify;

    @override
    int get hashCode =>
        action.hashCode +
        note.hashCode +
        notify.hashCode;

  factory AbuseClusterActionRequest.fromJson(Map<String, dynamic> json) => _$AbuseClusterActionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseClusterActionRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AbuseClusterActionRequestActionEnum {
@JsonValue(r'allow')
allow(r'allow'),
@JsonValue(r'hold_free')
holdFree(r'hold_free'),
@JsonValue(r'suspend')
suspend(r'suspend');

const AbuseClusterActionRequestActionEnum(this.value);

final String value;

@override
String toString() => value;
}


