//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'public_config_computer_sleep.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublicConfigComputerSleep {
  /// Returns a new [PublicConfigComputerSleep] instance.
  PublicConfigComputerSleep({

    required  this.defaultIdleSleepMinutes,

    required  this.idleSleepChoices,

    required  this.presenceIntervalSeconds,

    required  this.recentInputSeconds,

    required  this.stillWatchingSeconds,

    required  this.answerWindowSeconds,

    required  this.livePoolTtlSeconds,
  });

  @JsonKey(
    
    name: r'default_idle_sleep_minutes',
    required: true,
    includeIfNull: false,
  )


  final int defaultIdleSleepMinutes;



  @JsonKey(
    
    name: r'idle_sleep_choices',
    required: true,
    includeIfNull: false,
  )


  final List<int> idleSleepChoices;



  @JsonKey(
    
    name: r'presence_interval_seconds',
    required: true,
    includeIfNull: false,
  )


  final int presenceIntervalSeconds;



  @JsonKey(
    
    name: r'recent_input_seconds',
    required: true,
    includeIfNull: false,
  )


  final int recentInputSeconds;



  @JsonKey(
    
    name: r'still_watching_seconds',
    required: true,
    includeIfNull: false,
  )


  final int stillWatchingSeconds;



  @JsonKey(
    
    name: r'answer_window_seconds',
    required: true,
    includeIfNull: false,
  )


  final int answerWindowSeconds;



  @JsonKey(
    
    name: r'live_pool_ttl_seconds',
    required: true,
    includeIfNull: false,
  )


  final int livePoolTtlSeconds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublicConfigComputerSleep &&
      other.defaultIdleSleepMinutes == defaultIdleSleepMinutes &&
      other.idleSleepChoices == idleSleepChoices &&
      other.presenceIntervalSeconds == presenceIntervalSeconds &&
      other.recentInputSeconds == recentInputSeconds &&
      other.stillWatchingSeconds == stillWatchingSeconds &&
      other.answerWindowSeconds == answerWindowSeconds &&
      other.livePoolTtlSeconds == livePoolTtlSeconds;

    @override
    int get hashCode =>
        defaultIdleSleepMinutes.hashCode +
        idleSleepChoices.hashCode +
        presenceIntervalSeconds.hashCode +
        recentInputSeconds.hashCode +
        stillWatchingSeconds.hashCode +
        answerWindowSeconds.hashCode +
        livePoolTtlSeconds.hashCode;

  factory PublicConfigComputerSleep.fromJson(Map<String, dynamic> json) => _$PublicConfigComputerSleepFromJson(json);

  Map<String, dynamic> toJson() => _$PublicConfigComputerSleepToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

