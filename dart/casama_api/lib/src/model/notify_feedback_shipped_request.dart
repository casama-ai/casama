//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notify_feedback_shipped_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class NotifyFeedbackShippedRequest {
  /// Returns a new [NotifyFeedbackShippedRequest] instance.
  NotifyFeedbackShippedRequest({

    required  this.message,
  });

  @JsonKey(
    
    name: r'message',
    required: true,
    includeIfNull: false,
  )


  final String message;





    @override
    bool operator ==(Object other) => identical(this, other) || other is NotifyFeedbackShippedRequest &&
      other.message == message;

    @override
    int get hashCode =>
        message.hashCode;

  factory NotifyFeedbackShippedRequest.fromJson(Map<String, dynamic> json) => _$NotifyFeedbackShippedRequestFromJson(json);

  Map<String, dynamic> toJson() => _$NotifyFeedbackShippedRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

