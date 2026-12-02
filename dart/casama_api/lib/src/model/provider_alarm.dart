//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_alarm.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderAlarm {
  /// Returns a new [ProviderAlarm] instance.
  ProviderAlarm({

    required  this.level,

    required  this.startedAt,

    required  this.lastPushAt,

    required  this.snoozedUntil,

    required  this.endedAt,
  });

      /// 0 = no alarm; 70, 80, 90 or 95 = percent of its fullest start quota or machines; 100 = refusing starts
  @JsonKey(
    
    name: r'level',
    required: true,
    includeIfNull: false,
  )


  final int level;



  @JsonKey(
    
    name: r'started_at',
    required: true,
    includeIfNull: true,
  )


  final String? startedAt;



  @JsonKey(
    
    name: r'last_push_at',
    required: true,
    includeIfNull: true,
  )


  final String? lastPushAt;



  @JsonKey(
    
    name: r'snoozed_until',
    required: true,
    includeIfNull: true,
  )


  final String? snoozedUntil;



  @JsonKey(
    
    name: r'ended_at',
    required: true,
    includeIfNull: true,
  )


  final String? endedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderAlarm &&
      other.level == level &&
      other.startedAt == startedAt &&
      other.lastPushAt == lastPushAt &&
      other.snoozedUntil == snoozedUntil &&
      other.endedAt == endedAt;

    @override
    int get hashCode =>
        level.hashCode +
        (startedAt == null ? 0 : startedAt.hashCode) +
        (lastPushAt == null ? 0 : lastPushAt.hashCode) +
        (snoozedUntil == null ? 0 : snoozedUntil.hashCode) +
        (endedAt == null ? 0 : endedAt.hashCode);

  factory ProviderAlarm.fromJson(Map<String, dynamic> json) => _$ProviderAlarmFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderAlarmToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

