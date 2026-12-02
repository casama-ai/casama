//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_capacity_days_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderCapacityDaysInner {
  /// Returns a new [ProviderCapacityDaysInner] instance.
  ProviderCapacityDaysInner({

    required  this.day,

    required  this.peakHourPct,

    required  this.peakDayPct,
  });

  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final String day;



  @JsonKey(
    
    name: r'peak_hour_pct',
    required: true,
    includeIfNull: true,
  )


  final int? peakHourPct;



  @JsonKey(
    
    name: r'peak_day_pct',
    required: true,
    includeIfNull: true,
  )


  final int? peakDayPct;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderCapacityDaysInner &&
      other.day == day &&
      other.peakHourPct == peakHourPct &&
      other.peakDayPct == peakDayPct;

    @override
    int get hashCode =>
        day.hashCode +
        (peakHourPct == null ? 0 : peakHourPct.hashCode) +
        (peakDayPct == null ? 0 : peakDayPct.hashCode);

  factory ProviderCapacityDaysInner.fromJson(Map<String, dynamic> json) => _$ProviderCapacityDaysInnerFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderCapacityDaysInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

