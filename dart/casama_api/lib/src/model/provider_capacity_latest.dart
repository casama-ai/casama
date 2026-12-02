//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_capacity_latest.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderCapacityLatest {
  /// Returns a new [ProviderCapacityLatest] instance.
  ProviderCapacityLatest({

    required  this.at,

    required  this.tier,

    required  this.running,

    required  this.machines,

    required  this.machinesMax,

    required  this.startsHourUsed,

    required  this.startsHourMax,

    required  this.startsDayUsed,

    required  this.startsDayMax,

    required  this.extraStartsAllowed,

    required  this.costUsd,

    required  this.creditRemainingUsd,
  });

  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final String at;



  @JsonKey(
    
    name: r'tier',
    required: true,
    includeIfNull: true,
  )


  final String? tier;



  @JsonKey(
    
    name: r'running',
    required: true,
    includeIfNull: true,
  )


  final int? running;



  @JsonKey(
    
    name: r'machines',
    required: true,
    includeIfNull: true,
  )


  final int? machines;



  @JsonKey(
    
    name: r'machines_max',
    required: true,
    includeIfNull: true,
  )


  final int? machinesMax;



  @JsonKey(
    
    name: r'starts_hour_used',
    required: true,
    includeIfNull: true,
  )


  final int? startsHourUsed;



  @JsonKey(
    
    name: r'starts_hour_max',
    required: true,
    includeIfNull: true,
  )


  final int? startsHourMax;



  @JsonKey(
    
    name: r'starts_day_used',
    required: true,
    includeIfNull: true,
  )


  final int? startsDayUsed;



  @JsonKey(
    
    name: r'starts_day_max',
    required: true,
    includeIfNull: true,
  )


  final int? startsDayMax;



  @JsonKey(
    
    name: r'extra_starts_allowed',
    required: true,
    includeIfNull: true,
  )


  final bool? extraStartsAllowed;



  @JsonKey(
    
    name: r'cost_usd',
    required: true,
    includeIfNull: true,
  )


  final num? costUsd;



  @JsonKey(
    
    name: r'credit_remaining_usd',
    required: true,
    includeIfNull: true,
  )


  final num? creditRemainingUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderCapacityLatest &&
      other.at == at &&
      other.tier == tier &&
      other.running == running &&
      other.machines == machines &&
      other.machinesMax == machinesMax &&
      other.startsHourUsed == startsHourUsed &&
      other.startsHourMax == startsHourMax &&
      other.startsDayUsed == startsDayUsed &&
      other.startsDayMax == startsDayMax &&
      other.extraStartsAllowed == extraStartsAllowed &&
      other.costUsd == costUsd &&
      other.creditRemainingUsd == creditRemainingUsd;

    @override
    int get hashCode =>
        at.hashCode +
        (tier == null ? 0 : tier.hashCode) +
        (running == null ? 0 : running.hashCode) +
        (machines == null ? 0 : machines.hashCode) +
        (machinesMax == null ? 0 : machinesMax.hashCode) +
        (startsHourUsed == null ? 0 : startsHourUsed.hashCode) +
        (startsHourMax == null ? 0 : startsHourMax.hashCode) +
        (startsDayUsed == null ? 0 : startsDayUsed.hashCode) +
        (startsDayMax == null ? 0 : startsDayMax.hashCode) +
        (extraStartsAllowed == null ? 0 : extraStartsAllowed.hashCode) +
        (costUsd == null ? 0 : costUsd.hashCode) +
        (creditRemainingUsd == null ? 0 : creditRemainingUsd.hashCode);

  factory ProviderCapacityLatest.fromJson(Map<String, dynamic> json) => _$ProviderCapacityLatestFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderCapacityLatestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

