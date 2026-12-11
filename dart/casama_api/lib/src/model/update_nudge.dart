//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_nudge.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UpdateNudge {
  /// Returns a new [UpdateNudge] instance.
  UpdateNudge({

     this.afterDays,

     this.snoozeDays,

     this.webIdleMinutes,

     this.webCheckMinutes,
  });

      /// Days a newer build must be out before the banner shows (default 3)
          // minimum: 0
          // maximum: 60
  @JsonKey(
    
    name: r'after_days',
    required: false,
    includeIfNull: false,
  )


  final int? afterDays;



      /// Days Later hides the banner (default 7)
          // minimum: 1
          // maximum: 90
  @JsonKey(
    
    name: r'snooze_days',
    required: false,
    includeIfNull: false,
  )


  final int? snoozeDays;



      /// Minutes without input before a web tab may reload itself (default 10)
          // minimum: 1
          // maximum: 240
  @JsonKey(
    
    name: r'web_idle_minutes',
    required: false,
    includeIfNull: false,
  )


  final int? webIdleMinutes;



      /// Minutes between web checks for a newer build while visible (default 15)
          // minimum: 5
          // maximum: 240
  @JsonKey(
    
    name: r'web_check_minutes',
    required: false,
    includeIfNull: false,
  )


  final int? webCheckMinutes;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UpdateNudge &&
      other.afterDays == afterDays &&
      other.snoozeDays == snoozeDays &&
      other.webIdleMinutes == webIdleMinutes &&
      other.webCheckMinutes == webCheckMinutes;

    @override
    int get hashCode =>
        afterDays.hashCode +
        snoozeDays.hashCode +
        webIdleMinutes.hashCode +
        webCheckMinutes.hashCode;

  factory UpdateNudge.fromJson(Map<String, dynamic> json) => _$UpdateNudgeFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateNudgeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

