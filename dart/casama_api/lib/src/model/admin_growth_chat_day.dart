//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth_chat_day.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowthChatDay {
  /// Returns a new [AdminGrowthChatDay] instance.
  AdminGrowthChatDay({

    required  this.day,

    required  this.checkedMinutes,

    required  this.downMinutes,

    required  this.uptime,

    required  this.worstMs,
  });

  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final String day;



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
    
    name: r'uptime',
    required: true,
    includeIfNull: true,
  )


  final num? uptime;



  @JsonKey(
    
    name: r'worst_ms',
    required: true,
    includeIfNull: true,
  )


  final int? worstMs;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowthChatDay &&
      other.day == day &&
      other.checkedMinutes == checkedMinutes &&
      other.downMinutes == downMinutes &&
      other.uptime == uptime &&
      other.worstMs == worstMs;

    @override
    int get hashCode =>
        day.hashCode +
        checkedMinutes.hashCode +
        downMinutes.hashCode +
        (uptime == null ? 0 : uptime.hashCode) +
        (worstMs == null ? 0 : worstMs.hashCode);

  factory AdminGrowthChatDay.fromJson(Map<String, dynamic> json) => _$AdminGrowthChatDayFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthChatDayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

