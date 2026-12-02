//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/routine_delivery_status.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'routine_delivery.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RoutineDelivery {
  /// Returns a new [RoutineDelivery] instance.
  RoutineDelivery({

    required  this.id,

    required  this.routineId,

    required  this.triggerType,

    required  this.eventName,

    required  this.status,

    required  this.reason,

    required  this.runId,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'routine_id',
    required: true,
    includeIfNull: false,
  )


  final String routineId;



  @JsonKey(
    
    name: r'trigger_type',
    required: true,
    includeIfNull: false,
  )


  final String triggerType;



  @JsonKey(
    
    name: r'event_name',
    required: true,
    includeIfNull: true,
  )


  final String? eventName;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final RoutineDeliveryStatus status;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: true,
  )


  final String? reason;



  @JsonKey(
    
    name: r'run_id',
    required: true,
    includeIfNull: true,
  )


  final String? runId;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RoutineDelivery &&
      other.id == id &&
      other.routineId == routineId &&
      other.triggerType == triggerType &&
      other.eventName == eventName &&
      other.status == status &&
      other.reason == reason &&
      other.runId == runId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        routineId.hashCode +
        triggerType.hashCode +
        (eventName == null ? 0 : eventName.hashCode) +
        status.hashCode +
        (reason == null ? 0 : reason.hashCode) +
        (runId == null ? 0 : runId.hashCode) +
        createdAt.hashCode;

  factory RoutineDelivery.fromJson(Map<String, dynamic> json) => _$RoutineDeliveryFromJson(json);

  Map<String, dynamic> toJson() => _$RoutineDeliveryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

