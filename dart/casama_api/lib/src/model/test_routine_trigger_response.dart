//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/routine_delivery_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'test_routine_trigger_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TestRoutineTriggerResponse {
  /// Returns a new [TestRoutineTriggerResponse] instance.
  TestRoutineTriggerResponse({

    required  this.wouldFire,

    required  this.status,

     this.reason,

     this.gateScore,

     this.eventPreview,

     this.runId,
  });

  @JsonKey(
    
    name: r'would_fire',
    required: true,
    includeIfNull: false,
  )


  final bool wouldFire;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final RoutineDeliveryStatus status;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'gate_score',
    required: false,
    includeIfNull: false,
  )


  final num? gateScore;



  @JsonKey(
    
    name: r'event_preview',
    required: false,
    includeIfNull: false,
  )


  final String? eventPreview;



  @JsonKey(
    
    name: r'run_id',
    required: false,
    includeIfNull: false,
  )


  final String? runId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TestRoutineTriggerResponse &&
      other.wouldFire == wouldFire &&
      other.status == status &&
      other.reason == reason &&
      other.gateScore == gateScore &&
      other.eventPreview == eventPreview &&
      other.runId == runId;

    @override
    int get hashCode =>
        wouldFire.hashCode +
        status.hashCode +
        (reason == null ? 0 : reason.hashCode) +
        (gateScore == null ? 0 : gateScore.hashCode) +
        (eventPreview == null ? 0 : eventPreview.hashCode) +
        (runId == null ? 0 : runId.hashCode);

  factory TestRoutineTriggerResponse.fromJson(Map<String, dynamic> json) => _$TestRoutineTriggerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TestRoutineTriggerResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

