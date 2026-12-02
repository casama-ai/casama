//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_routine_trigger_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TestRoutineTriggerRequest {
  /// Returns a new [TestRoutineTriggerRequest] instance.
  TestRoutineTriggerRequest({

     this.dryRun,

     this.eventName,

     this.payload,
  });

      /// Default true: test filters & gate without spending a run
  @JsonKey(
    
    name: r'dry_run',
    required: false,
    includeIfNull: false,
  )


  final bool? dryRun;



  @JsonKey(
    
    name: r'event_name',
    required: false,
    includeIfNull: false,
  )


  final String? eventName;



  @JsonKey(
    
    name: r'payload',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object?>? payload;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TestRoutineTriggerRequest &&
      other.dryRun == dryRun &&
      other.eventName == eventName &&
      other.payload == payload;

    @override
    int get hashCode =>
        dryRun.hashCode +
        eventName.hashCode +
        payload.hashCode;

  factory TestRoutineTriggerRequest.fromJson(Map<String, dynamic> json) => _$TestRoutineTriggerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$TestRoutineTriggerRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

