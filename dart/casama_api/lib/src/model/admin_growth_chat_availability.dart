//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_growth_chat_day.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth_chat_availability.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowthChatAvailability {
  /// Returns a new [AdminGrowthChatAvailability] instance.
  AdminGrowthChatAvailability({

    required  this.uptime,

    required  this.checkedMinutes,

    required  this.downMinutes,

    required  this.days,
  });

  @JsonKey(
    
    name: r'uptime',
    required: true,
    includeIfNull: true,
  )


  final num? uptime;



  @JsonKey(
    
    name: r'checked_minutes',
    required: true,
    includeIfNull: false,
  )


  final int checkedMinutes;



  @JsonKey(
    
    name: r'down_minutes',
    required: true,
    includeIfNull: false,
  )


  final int downMinutes;



  @JsonKey(
    
    name: r'days',
    required: true,
    includeIfNull: false,
  )


  final List<AdminGrowthChatDay> days;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowthChatAvailability &&
      other.uptime == uptime &&
      other.checkedMinutes == checkedMinutes &&
      other.downMinutes == downMinutes &&
      other.days == days;

    @override
    int get hashCode =>
        (uptime == null ? 0 : uptime.hashCode) +
        checkedMinutes.hashCode +
        downMinutes.hashCode +
        days.hashCode;

  factory AdminGrowthChatAvailability.fromJson(Map<String, dynamic> json) => _$AdminGrowthChatAvailabilityFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthChatAvailabilityToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

