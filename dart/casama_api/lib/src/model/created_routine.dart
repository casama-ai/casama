//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/event_match_rule.dart';
import 'package:casama_api/src/model/calendar_trigger_config.dart';
import 'package:casama_api/src/model/message_trigger_config.dart';
import 'package:casama_api/src/model/routine_trigger.dart';
import 'package:casama_api/src/model/webhook_trigger_config.dart';
import 'package:casama_api/src/model/app_event_trigger_config.dart';
import 'package:casama_api/src/model/device_trigger_config.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'created_routine.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatedRoutine {
  /// Returns a new [CreatedRoutine] instance.
  CreatedRoutine({

    required  this.id,

    required  this.botId,

    required  this.name,

    required  this.instructionsMd,

    required  this.scheduleCron,

    required  this.timezone,

    required  this.trigger,

     this.calendar,

     this.message,

     this.device,

     this.appEvent,

     this.webhook,

     this.match,

     this.conditionMd,

     this.cooldownSeconds,

     this.debounceSeconds,

     this.ignoreSelf,

     this.triggerStatus,

     this.triggerError,

    required  this.notify,

    required  this.enabled,

    required  this.nextRunAt,

    required  this.lastRunAt,

     this.endsAt,

     this.maxRuns,

     this.runCount,

     this.browser,

     this.computer,

     this.usesComputer,

     this.waitingForModel,

    required  this.conversationId,

    required  this.createdAt,

     this.webhookUrl,

     this.webhookSecret,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'bot_id',
    required: true,
    includeIfNull: false,
  )


  final String botId;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'instructions_md',
    required: true,
    includeIfNull: false,
  )


  final String instructionsMd;



  @JsonKey(
    
    name: r'schedule_cron',
    required: true,
    includeIfNull: true,
  )


  final String? scheduleCron;



  @JsonKey(
    
    name: r'timezone',
    required: true,
    includeIfNull: false,
  )


  final String timezone;



  @JsonKey(
    
    name: r'trigger',
    required: true,
    includeIfNull: false,
  )


  final RoutineTrigger trigger;



  @JsonKey(
    
    name: r'calendar',
    required: false,
    includeIfNull: false,
  )


  final CalendarTriggerConfig? calendar;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final MessageTriggerConfig? message;



  @JsonKey(
    
    name: r'device',
    required: false,
    includeIfNull: false,
  )


  final DeviceTriggerConfig? device;



  @JsonKey(
    
    name: r'app_event',
    required: false,
    includeIfNull: false,
  )


  final AppEventTriggerConfig? appEvent;



  @JsonKey(
    
    name: r'webhook',
    required: false,
    includeIfNull: false,
  )


  final WebhookTriggerConfig? webhook;



  @JsonKey(
    
    name: r'match',
    required: false,
    includeIfNull: false,
  )


  final List<EventMatchRule>? match;



      /// Optional natural-language filter evaluated by the Decision Model before waking the bot
  @JsonKey(
    
    name: r'condition_md',
    required: false,
    includeIfNull: false,
  )


  final String? conditionMd;



          // minimum: 0
          // maximum: 86400
  @JsonKey(
    
    name: r'cooldown_seconds',
    required: false,
    includeIfNull: false,
  )


  final int? cooldownSeconds;



          // minimum: 0
          // maximum: 300
  @JsonKey(
    
    name: r'debounce_seconds',
    required: false,
    includeIfNull: false,
  )


  final int? debounceSeconds;



  @JsonKey(
    
    name: r'ignore_self',
    required: false,
    includeIfNull: false,
  )


  final bool? ignoreSelf;



      /// Subscription health for app_event routines
  @JsonKey(
    
    name: r'trigger_status',
    required: false,
    includeIfNull: false,
  )


  final CreatedRoutineTriggerStatusEnum? triggerStatus;



  @JsonKey(
    
    name: r'trigger_error',
    required: false,
    includeIfNull: false,
  )


  final String? triggerError;



  @JsonKey(
    
    name: r'notify',
    required: true,
    includeIfNull: false,
  )


  final bool notify;



  @JsonKey(
    
    name: r'enabled',
    required: true,
    includeIfNull: false,
  )


  final bool enabled;



  @JsonKey(
    
    name: r'next_run_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? nextRunAt;



  @JsonKey(
    
    name: r'last_run_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastRunAt;



      /// When it switches itself off for good (D-262)
  @JsonKey(
    
    name: r'ends_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endsAt;



      /// How many runs before it switches itself off (D-262)
  @JsonKey(
    
    name: r'max_runs',
    required: false,
    includeIfNull: false,
  )


  final int? maxRuns;



      /// Runs that count toward max_runs (manual runs don't)
  @JsonKey(
    
    name: r'run_count',
    required: false,
    includeIfNull: false,
  )


  final int? runCount;



      /// Where its browser work happens (D-323 C13): \"computer\" (the bot's own), \"mine\" (your Chrome; waits until it's online) or \"mine_or_computer\"
  @JsonKey(
    
    name: r'browser',
    required: false,
    includeIfNull: false,
  )


  final CreatedRoutineBrowserEnum? browser;



      /// Where its computer work happens (computer places): \"bot_computer\" (the bot's own, the default) or \"my_computer\" (your own computer, when it is on and lets the bot in)
  @JsonKey(
    
    name: r'computer',
    required: false,
    includeIfNull: false,
  )


  final CreatedRoutineComputerEnum? computer;



      /// Whether its runs may use a computer at all (D-627). Off: no files, shell or computer browser, and no computer is started. Defaults to off for briefs and check-ins, on otherwise
  @JsonKey(
    
    name: r'uses_computer',
    required: false,
    includeIfNull: false,
  )


  final bool? usesComputer;



      /// True when a scheduled run was skipped because Casama's models are off for this plan and no own provider is connected (docs/OWN-KEYS-PLAN.md §3.4)
  @JsonKey(
    
    name: r'waiting_for_model',
    required: false,
    includeIfNull: false,
  )


  final bool? waitingForModel;



  @JsonKey(
    
    name: r'conversation_id',
    required: true,
    includeIfNull: true,
  )


  final String? conversationId;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'webhook_url',
    required: false,
    includeIfNull: false,
  )


  final String? webhookUrl;



      /// Shown once; sign requests with HMAC-SHA256
  @JsonKey(
    
    name: r'webhook_secret',
    required: false,
    includeIfNull: false,
  )


  final String? webhookSecret;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatedRoutine &&
      other.id == id &&
      other.botId == botId &&
      other.name == name &&
      other.instructionsMd == instructionsMd &&
      other.scheduleCron == scheduleCron &&
      other.timezone == timezone &&
      other.trigger == trigger &&
      other.calendar == calendar &&
      other.message == message &&
      other.device == device &&
      other.appEvent == appEvent &&
      other.webhook == webhook &&
      other.match == match &&
      other.conditionMd == conditionMd &&
      other.cooldownSeconds == cooldownSeconds &&
      other.debounceSeconds == debounceSeconds &&
      other.ignoreSelf == ignoreSelf &&
      other.triggerStatus == triggerStatus &&
      other.triggerError == triggerError &&
      other.notify == notify &&
      other.enabled == enabled &&
      other.nextRunAt == nextRunAt &&
      other.lastRunAt == lastRunAt &&
      other.endsAt == endsAt &&
      other.maxRuns == maxRuns &&
      other.runCount == runCount &&
      other.browser == browser &&
      other.computer == computer &&
      other.usesComputer == usesComputer &&
      other.waitingForModel == waitingForModel &&
      other.conversationId == conversationId &&
      other.createdAt == createdAt &&
      other.webhookUrl == webhookUrl &&
      other.webhookSecret == webhookSecret;

    @override
    int get hashCode =>
        id.hashCode +
        botId.hashCode +
        name.hashCode +
        instructionsMd.hashCode +
        (scheduleCron == null ? 0 : scheduleCron.hashCode) +
        timezone.hashCode +
        trigger.hashCode +
        (calendar == null ? 0 : calendar.hashCode) +
        (message == null ? 0 : message.hashCode) +
        (device == null ? 0 : device.hashCode) +
        (appEvent == null ? 0 : appEvent.hashCode) +
        (webhook == null ? 0 : webhook.hashCode) +
        match.hashCode +
        (conditionMd == null ? 0 : conditionMd.hashCode) +
        cooldownSeconds.hashCode +
        debounceSeconds.hashCode +
        ignoreSelf.hashCode +
        (triggerStatus == null ? 0 : triggerStatus.hashCode) +
        (triggerError == null ? 0 : triggerError.hashCode) +
        notify.hashCode +
        enabled.hashCode +
        (nextRunAt == null ? 0 : nextRunAt.hashCode) +
        (lastRunAt == null ? 0 : lastRunAt.hashCode) +
        (endsAt == null ? 0 : endsAt.hashCode) +
        (maxRuns == null ? 0 : maxRuns.hashCode) +
        runCount.hashCode +
        browser.hashCode +
        computer.hashCode +
        usesComputer.hashCode +
        waitingForModel.hashCode +
        (conversationId == null ? 0 : conversationId.hashCode) +
        createdAt.hashCode +
        webhookUrl.hashCode +
        webhookSecret.hashCode;

  factory CreatedRoutine.fromJson(Map<String, dynamic> json) => _$CreatedRoutineFromJson(json);

  Map<String, dynamic> toJson() => _$CreatedRoutineToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

/// Subscription health for app_event routines
enum CreatedRoutineTriggerStatusEnum {
    /// Subscription health for app_event routines
@JsonValue(r'pending')
pending(r'pending'),
    /// Subscription health for app_event routines
@JsonValue(r'active')
active(r'active'),
    /// Subscription health for app_event routines
@JsonValue(r'error')
error(r'error'),
    /// Subscription health for app_event routines
@JsonValue(r'removing')
removing(r'removing');

const CreatedRoutineTriggerStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


/// Where its browser work happens (D-323 C13): \"computer\" (the bot's own), \"mine\" (your Chrome; waits until it's online) or \"mine_or_computer\"
enum CreatedRoutineBrowserEnum {
    /// Where its browser work happens (D-323 C13): \"computer\" (the bot's own), \"mine\" (your Chrome; waits until it's online) or \"mine_or_computer\"
@JsonValue(r'computer')
computer(r'computer'),
    /// Where its browser work happens (D-323 C13): \"computer\" (the bot's own), \"mine\" (your Chrome; waits until it's online) or \"mine_or_computer\"
@JsonValue(r'mine')
mine(r'mine'),
    /// Where its browser work happens (D-323 C13): \"computer\" (the bot's own), \"mine\" (your Chrome; waits until it's online) or \"mine_or_computer\"
@JsonValue(r'mine_or_computer')
mineOrComputer(r'mine_or_computer');

const CreatedRoutineBrowserEnum(this.value);

final String value;

@override
String toString() => value;
}


/// Where its computer work happens (computer places): \"bot_computer\" (the bot's own, the default) or \"my_computer\" (your own computer, when it is on and lets the bot in)
enum CreatedRoutineComputerEnum {
    /// Where its computer work happens (computer places): \"bot_computer\" (the bot's own, the default) or \"my_computer\" (your own computer, when it is on and lets the bot in)
@JsonValue(r'bot_computer')
botComputer(r'bot_computer'),
    /// Where its computer work happens (computer places): \"bot_computer\" (the bot's own, the default) or \"my_computer\" (your own computer, when it is on and lets the bot in)
@JsonValue(r'my_computer')
myComputer(r'my_computer');

const CreatedRoutineComputerEnum(this.value);

final String value;

@override
String toString() => value;
}


