//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/provider_alarm.dart';
import 'package:casama_api/src/model/provider_capacity_refusals24h_inner.dart';
import 'package:casama_api/src/model/provider_capacity_days_inner.dart';
import 'package:casama_api/src/model/provider_capacity_start_times7d_inner.dart';
import 'package:casama_api/src/model/provider_capacity_latest.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_capacity.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderCapacity {
  /// Returns a new [ProviderCapacity] instance.
  ProviderCapacity({

    required  this.provider,

    required  this.name,

    required  this.latest,

    required  this.alarm,

    required  this.refusals24h,

    required  this.refusals7d,

    required  this.startTimes7d,

    required  this.days,
  });

  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final String provider;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'latest',
    required: true,
    includeIfNull: true,
  )


  final ProviderCapacityLatest? latest;



  @JsonKey(
    
    name: r'alarm',
    required: true,
    includeIfNull: false,
  )


  final ProviderAlarm alarm;



  @JsonKey(
    
    name: r'refusals_24h',
    required: true,
    includeIfNull: false,
  )


  final List<ProviderCapacityRefusals24hInner> refusals24h;



  @JsonKey(
    
    name: r'refusals_7d',
    required: true,
    includeIfNull: false,
  )


  final int refusals7d;



  @JsonKey(
    
    name: r'start_times_7d',
    required: true,
    includeIfNull: false,
  )


  final List<ProviderCapacityStartTimes7dInner> startTimes7d;



  @JsonKey(
    
    name: r'days',
    required: true,
    includeIfNull: false,
  )


  final List<ProviderCapacityDaysInner> days;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderCapacity &&
      other.provider == provider &&
      other.name == name &&
      other.latest == latest &&
      other.alarm == alarm &&
      other.refusals24h == refusals24h &&
      other.refusals7d == refusals7d &&
      other.startTimes7d == startTimes7d &&
      other.days == days;

    @override
    int get hashCode =>
        provider.hashCode +
        name.hashCode +
        (latest == null ? 0 : latest.hashCode) +
        alarm.hashCode +
        refusals24h.hashCode +
        refusals7d.hashCode +
        startTimes7d.hashCode +
        days.hashCode;

  factory ProviderCapacity.fromJson(Map<String, dynamic> json) => _$ProviderCapacityFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderCapacityToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

