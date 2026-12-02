// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RoutineCWProxy {
  Routine id(String id);

  Routine botId(String botId);

  Routine name(String name);

  Routine instructionsMd(String instructionsMd);

  Routine scheduleCron(String? scheduleCron);

  Routine timezone(String timezone);

  Routine trigger(RoutineTrigger trigger);

  Routine calendar(CalendarTriggerConfig? calendar);

  Routine message(MessageTriggerConfig? message);

  Routine device(DeviceTriggerConfig? device);

  Routine appEvent(AppEventTriggerConfig? appEvent);

  Routine webhook(WebhookTriggerConfig? webhook);

  Routine match(List<EventMatchRule>? match);

  Routine conditionMd(String? conditionMd);

  Routine cooldownSeconds(int? cooldownSeconds);

  Routine debounceSeconds(int? debounceSeconds);

  Routine ignoreSelf(bool? ignoreSelf);

  Routine triggerStatus(RoutineTriggerStatusEnum? triggerStatus);

  Routine triggerError(String? triggerError);

  Routine notify(bool notify);

  Routine enabled(bool enabled);

  Routine nextRunAt(DateTime? nextRunAt);

  Routine lastRunAt(DateTime? lastRunAt);

  Routine endsAt(DateTime? endsAt);

  Routine maxRuns(int? maxRuns);

  Routine runCount(int? runCount);

  Routine browser(RoutineBrowserEnum? browser);

  Routine computer(RoutineComputerEnum? computer);

  Routine usesComputer(bool? usesComputer);

  Routine waitingForModel(bool? waitingForModel);

  Routine conversationId(String? conversationId);

  Routine createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `Routine(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// Routine(...).copyWith(id: 12, name: "My name")
  /// ```
  Routine call({
    String id,
    String botId,
    String name,
    String instructionsMd,
    String? scheduleCron,
    String timezone,
    RoutineTrigger trigger,
    CalendarTriggerConfig? calendar,
    MessageTriggerConfig? message,
    DeviceTriggerConfig? device,
    AppEventTriggerConfig? appEvent,
    WebhookTriggerConfig? webhook,
    List<EventMatchRule>? match,
    String? conditionMd,
    int? cooldownSeconds,
    int? debounceSeconds,
    bool? ignoreSelf,
    RoutineTriggerStatusEnum? triggerStatus,
    String? triggerError,
    bool notify,
    bool enabled,
    DateTime? nextRunAt,
    DateTime? lastRunAt,
    DateTime? endsAt,
    int? maxRuns,
    int? runCount,
    RoutineBrowserEnum? browser,
    RoutineComputerEnum? computer,
    bool? usesComputer,
    bool? waitingForModel,
    String? conversationId,
    DateTime createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfRoutine.copyWith(...)` or call `instanceOfRoutine.copyWith.fieldName(value)` for a single field.
class _$RoutineCWProxyImpl implements _$RoutineCWProxy {
  const _$RoutineCWProxyImpl(this._value);

  final Routine _value;

  @override
  Routine id(String id) => call(id: id);

  @override
  Routine botId(String botId) => call(botId: botId);

  @override
  Routine name(String name) => call(name: name);

  @override
  Routine instructionsMd(String instructionsMd) =>
      call(instructionsMd: instructionsMd);

  @override
  Routine scheduleCron(String? scheduleCron) =>
      call(scheduleCron: scheduleCron);

  @override
  Routine timezone(String timezone) => call(timezone: timezone);

  @override
  Routine trigger(RoutineTrigger trigger) => call(trigger: trigger);

  @override
  Routine calendar(CalendarTriggerConfig? calendar) => call(calendar: calendar);

  @override
  Routine message(MessageTriggerConfig? message) => call(message: message);

  @override
  Routine device(DeviceTriggerConfig? device) => call(device: device);

  @override
  Routine appEvent(AppEventTriggerConfig? appEvent) => call(appEvent: appEvent);

  @override
  Routine webhook(WebhookTriggerConfig? webhook) => call(webhook: webhook);

  @override
  Routine match(List<EventMatchRule>? match) => call(match: match);

  @override
  Routine conditionMd(String? conditionMd) => call(conditionMd: conditionMd);

  @override
  Routine cooldownSeconds(int? cooldownSeconds) =>
      call(cooldownSeconds: cooldownSeconds);

  @override
  Routine debounceSeconds(int? debounceSeconds) =>
      call(debounceSeconds: debounceSeconds);

  @override
  Routine ignoreSelf(bool? ignoreSelf) => call(ignoreSelf: ignoreSelf);

  @override
  Routine triggerStatus(RoutineTriggerStatusEnum? triggerStatus) =>
      call(triggerStatus: triggerStatus);

  @override
  Routine triggerError(String? triggerError) =>
      call(triggerError: triggerError);

  @override
  Routine notify(bool notify) => call(notify: notify);

  @override
  Routine enabled(bool enabled) => call(enabled: enabled);

  @override
  Routine nextRunAt(DateTime? nextRunAt) => call(nextRunAt: nextRunAt);

  @override
  Routine lastRunAt(DateTime? lastRunAt) => call(lastRunAt: lastRunAt);

  @override
  Routine endsAt(DateTime? endsAt) => call(endsAt: endsAt);

  @override
  Routine maxRuns(int? maxRuns) => call(maxRuns: maxRuns);

  @override
  Routine runCount(int? runCount) => call(runCount: runCount);

  @override
  Routine browser(RoutineBrowserEnum? browser) => call(browser: browser);

  @override
  Routine computer(RoutineComputerEnum? computer) => call(computer: computer);

  @override
  Routine usesComputer(bool? usesComputer) => call(usesComputer: usesComputer);

  @override
  Routine waitingForModel(bool? waitingForModel) =>
      call(waitingForModel: waitingForModel);

  @override
  Routine conversationId(String? conversationId) =>
      call(conversationId: conversationId);

  @override
  Routine createdAt(DateTime createdAt) => call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `Routine(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// Routine(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  Routine call({
    Object? id = const $CopyWithPlaceholder(),
    Object? botId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? instructionsMd = const $CopyWithPlaceholder(),
    Object? scheduleCron = const $CopyWithPlaceholder(),
    Object? timezone = const $CopyWithPlaceholder(),
    Object? trigger = const $CopyWithPlaceholder(),
    Object? calendar = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? device = const $CopyWithPlaceholder(),
    Object? appEvent = const $CopyWithPlaceholder(),
    Object? webhook = const $CopyWithPlaceholder(),
    Object? match = const $CopyWithPlaceholder(),
    Object? conditionMd = const $CopyWithPlaceholder(),
    Object? cooldownSeconds = const $CopyWithPlaceholder(),
    Object? debounceSeconds = const $CopyWithPlaceholder(),
    Object? ignoreSelf = const $CopyWithPlaceholder(),
    Object? triggerStatus = const $CopyWithPlaceholder(),
    Object? triggerError = const $CopyWithPlaceholder(),
    Object? notify = const $CopyWithPlaceholder(),
    Object? enabled = const $CopyWithPlaceholder(),
    Object? nextRunAt = const $CopyWithPlaceholder(),
    Object? lastRunAt = const $CopyWithPlaceholder(),
    Object? endsAt = const $CopyWithPlaceholder(),
    Object? maxRuns = const $CopyWithPlaceholder(),
    Object? runCount = const $CopyWithPlaceholder(),
    Object? browser = const $CopyWithPlaceholder(),
    Object? computer = const $CopyWithPlaceholder(),
    Object? usesComputer = const $CopyWithPlaceholder(),
    Object? waitingForModel = const $CopyWithPlaceholder(),
    Object? conversationId = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return Routine(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      botId: botId == const $CopyWithPlaceholder() || botId == null
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      instructionsMd:
          instructionsMd == const $CopyWithPlaceholder() ||
              instructionsMd == null
          ? _value.instructionsMd
          // ignore: cast_nullable_to_non_nullable
          : instructionsMd as String,
      scheduleCron: scheduleCron == const $CopyWithPlaceholder()
          ? _value.scheduleCron
          // ignore: cast_nullable_to_non_nullable
          : scheduleCron as String?,
      timezone: timezone == const $CopyWithPlaceholder() || timezone == null
          ? _value.timezone
          // ignore: cast_nullable_to_non_nullable
          : timezone as String,
      trigger: trigger == const $CopyWithPlaceholder() || trigger == null
          ? _value.trigger
          // ignore: cast_nullable_to_non_nullable
          : trigger as RoutineTrigger,
      calendar: calendar == const $CopyWithPlaceholder()
          ? _value.calendar
          // ignore: cast_nullable_to_non_nullable
          : calendar as CalendarTriggerConfig?,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as MessageTriggerConfig?,
      device: device == const $CopyWithPlaceholder()
          ? _value.device
          // ignore: cast_nullable_to_non_nullable
          : device as DeviceTriggerConfig?,
      appEvent: appEvent == const $CopyWithPlaceholder()
          ? _value.appEvent
          // ignore: cast_nullable_to_non_nullable
          : appEvent as AppEventTriggerConfig?,
      webhook: webhook == const $CopyWithPlaceholder()
          ? _value.webhook
          // ignore: cast_nullable_to_non_nullable
          : webhook as WebhookTriggerConfig?,
      match: match == const $CopyWithPlaceholder()
          ? _value.match
          // ignore: cast_nullable_to_non_nullable
          : match as List<EventMatchRule>?,
      conditionMd: conditionMd == const $CopyWithPlaceholder()
          ? _value.conditionMd
          // ignore: cast_nullable_to_non_nullable
          : conditionMd as String?,
      cooldownSeconds: cooldownSeconds == const $CopyWithPlaceholder()
          ? _value.cooldownSeconds
          // ignore: cast_nullable_to_non_nullable
          : cooldownSeconds as int?,
      debounceSeconds: debounceSeconds == const $CopyWithPlaceholder()
          ? _value.debounceSeconds
          // ignore: cast_nullable_to_non_nullable
          : debounceSeconds as int?,
      ignoreSelf: ignoreSelf == const $CopyWithPlaceholder()
          ? _value.ignoreSelf
          // ignore: cast_nullable_to_non_nullable
          : ignoreSelf as bool?,
      triggerStatus: triggerStatus == const $CopyWithPlaceholder()
          ? _value.triggerStatus
          // ignore: cast_nullable_to_non_nullable
          : triggerStatus as RoutineTriggerStatusEnum?,
      triggerError: triggerError == const $CopyWithPlaceholder()
          ? _value.triggerError
          // ignore: cast_nullable_to_non_nullable
          : triggerError as String?,
      notify: notify == const $CopyWithPlaceholder() || notify == null
          ? _value.notify
          // ignore: cast_nullable_to_non_nullable
          : notify as bool,
      enabled: enabled == const $CopyWithPlaceholder() || enabled == null
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool,
      nextRunAt: nextRunAt == const $CopyWithPlaceholder()
          ? _value.nextRunAt
          // ignore: cast_nullable_to_non_nullable
          : nextRunAt as DateTime?,
      lastRunAt: lastRunAt == const $CopyWithPlaceholder()
          ? _value.lastRunAt
          // ignore: cast_nullable_to_non_nullable
          : lastRunAt as DateTime?,
      endsAt: endsAt == const $CopyWithPlaceholder()
          ? _value.endsAt
          // ignore: cast_nullable_to_non_nullable
          : endsAt as DateTime?,
      maxRuns: maxRuns == const $CopyWithPlaceholder()
          ? _value.maxRuns
          // ignore: cast_nullable_to_non_nullable
          : maxRuns as int?,
      runCount: runCount == const $CopyWithPlaceholder()
          ? _value.runCount
          // ignore: cast_nullable_to_non_nullable
          : runCount as int?,
      browser: browser == const $CopyWithPlaceholder()
          ? _value.browser
          // ignore: cast_nullable_to_non_nullable
          : browser as RoutineBrowserEnum?,
      computer: computer == const $CopyWithPlaceholder()
          ? _value.computer
          // ignore: cast_nullable_to_non_nullable
          : computer as RoutineComputerEnum?,
      usesComputer: usesComputer == const $CopyWithPlaceholder()
          ? _value.usesComputer
          // ignore: cast_nullable_to_non_nullable
          : usesComputer as bool?,
      waitingForModel: waitingForModel == const $CopyWithPlaceholder()
          ? _value.waitingForModel
          // ignore: cast_nullable_to_non_nullable
          : waitingForModel as bool?,
      conversationId: conversationId == const $CopyWithPlaceholder()
          ? _value.conversationId
          // ignore: cast_nullable_to_non_nullable
          : conversationId as String?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $RoutineCopyWith on Routine {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfRoutine.copyWith(...)` or `instanceOfRoutine.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RoutineCWProxy get copyWith => _$RoutineCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Routine _$RoutineFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Routine',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'bot_id',
        'name',
        'instructions_md',
        'schedule_cron',
        'timezone',
        'trigger',
        'notify',
        'enabled',
        'next_run_at',
        'last_run_at',
        'conversation_id',
        'created_at',
      ],
    );
    final val = Routine(
      id: $checkedConvert('id', (v) => v as String),
      botId: $checkedConvert('bot_id', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      instructionsMd: $checkedConvert('instructions_md', (v) => v as String),
      scheduleCron: $checkedConvert('schedule_cron', (v) => v as String?),
      timezone: $checkedConvert('timezone', (v) => v as String),
      trigger: $checkedConvert(
        'trigger',
        (v) => $enumDecode(_$RoutineTriggerEnumMap, v),
      ),
      calendar: $checkedConvert(
        'calendar',
        (v) => v == null
            ? null
            : CalendarTriggerConfig.fromJson(v as Map<String, dynamic>),
      ),
      message: $checkedConvert(
        'message',
        (v) => v == null
            ? null
            : MessageTriggerConfig.fromJson(v as Map<String, dynamic>),
      ),
      device: $checkedConvert(
        'device',
        (v) => v == null
            ? null
            : DeviceTriggerConfig.fromJson(v as Map<String, dynamic>),
      ),
      appEvent: $checkedConvert(
        'app_event',
        (v) => v == null
            ? null
            : AppEventTriggerConfig.fromJson(v as Map<String, dynamic>),
      ),
      webhook: $checkedConvert(
        'webhook',
        (v) => v == null
            ? null
            : WebhookTriggerConfig.fromJson(v as Map<String, dynamic>),
      ),
      match: $checkedConvert(
        'match',
        (v) => (v as List<dynamic>?)
            ?.map((e) => EventMatchRule.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      conditionMd: $checkedConvert('condition_md', (v) => v as String?),
      cooldownSeconds: $checkedConvert(
        'cooldown_seconds',
        (v) => (v as num?)?.toInt(),
      ),
      debounceSeconds: $checkedConvert(
        'debounce_seconds',
        (v) => (v as num?)?.toInt(),
      ),
      ignoreSelf: $checkedConvert('ignore_self', (v) => v as bool?),
      triggerStatus: $checkedConvert(
        'trigger_status',
        (v) => $enumDecodeNullable(_$RoutineTriggerStatusEnumEnumMap, v),
      ),
      triggerError: $checkedConvert('trigger_error', (v) => v as String?),
      notify: $checkedConvert('notify', (v) => v as bool),
      enabled: $checkedConvert('enabled', (v) => v as bool),
      nextRunAt: $checkedConvert(
        'next_run_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      lastRunAt: $checkedConvert(
        'last_run_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      endsAt: $checkedConvert(
        'ends_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      maxRuns: $checkedConvert('max_runs', (v) => (v as num?)?.toInt()),
      runCount: $checkedConvert('run_count', (v) => (v as num?)?.toInt()),
      browser: $checkedConvert(
        'browser',
        (v) => $enumDecodeNullable(_$RoutineBrowserEnumEnumMap, v),
      ),
      computer: $checkedConvert(
        'computer',
        (v) => $enumDecodeNullable(_$RoutineComputerEnumEnumMap, v),
      ),
      usesComputer: $checkedConvert('uses_computer', (v) => v as bool?),
      waitingForModel: $checkedConvert('waiting_for_model', (v) => v as bool?),
      conversationId: $checkedConvert('conversation_id', (v) => v as String?),
      createdAt: $checkedConvert(
        'created_at',
        (v) => DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'botId': 'bot_id',
    'instructionsMd': 'instructions_md',
    'scheduleCron': 'schedule_cron',
    'appEvent': 'app_event',
    'conditionMd': 'condition_md',
    'cooldownSeconds': 'cooldown_seconds',
    'debounceSeconds': 'debounce_seconds',
    'ignoreSelf': 'ignore_self',
    'triggerStatus': 'trigger_status',
    'triggerError': 'trigger_error',
    'nextRunAt': 'next_run_at',
    'lastRunAt': 'last_run_at',
    'endsAt': 'ends_at',
    'maxRuns': 'max_runs',
    'runCount': 'run_count',
    'usesComputer': 'uses_computer',
    'waitingForModel': 'waiting_for_model',
    'conversationId': 'conversation_id',
    'createdAt': 'created_at',
  },
);

Map<String, dynamic> _$RoutineToJson(Routine instance) => <String, dynamic>{
  'id': instance.id,
  'bot_id': instance.botId,
  'name': instance.name,
  'instructions_md': instance.instructionsMd,
  'schedule_cron': instance.scheduleCron,
  'timezone': instance.timezone,
  'trigger': _$RoutineTriggerEnumMap[instance.trigger]!,
  'calendar': ?instance.calendar?.toJson(),
  'message': ?instance.message?.toJson(),
  'device': ?instance.device?.toJson(),
  'app_event': ?instance.appEvent?.toJson(),
  'webhook': ?instance.webhook?.toJson(),
  'match': ?instance.match?.map((e) => e.toJson()).toList(),
  'condition_md': ?instance.conditionMd,
  'cooldown_seconds': ?instance.cooldownSeconds,
  'debounce_seconds': ?instance.debounceSeconds,
  'ignore_self': ?instance.ignoreSelf,
  'trigger_status': ?_$RoutineTriggerStatusEnumEnumMap[instance.triggerStatus],
  'trigger_error': ?instance.triggerError,
  'notify': instance.notify,
  'enabled': instance.enabled,
  'next_run_at': instance.nextRunAt?.toIso8601String(),
  'last_run_at': instance.lastRunAt?.toIso8601String(),
  'ends_at': ?instance.endsAt?.toIso8601String(),
  'max_runs': ?instance.maxRuns,
  'run_count': ?instance.runCount,
  'browser': ?_$RoutineBrowserEnumEnumMap[instance.browser],
  'computer': ?_$RoutineComputerEnumEnumMap[instance.computer],
  'uses_computer': ?instance.usesComputer,
  'waiting_for_model': ?instance.waitingForModel,
  'conversation_id': instance.conversationId,
  'created_at': instance.createdAt.toIso8601String(),
};

const _$RoutineTriggerEnumMap = {
  RoutineTrigger.schedule: 'schedule',
  RoutineTrigger.once: 'once',
  RoutineTrigger.appEvent: 'app_event',
  RoutineTrigger.github: 'github',
  RoutineTrigger.webhook: 'webhook',
  RoutineTrigger.calendarEvent: 'calendar_event',
  RoutineTrigger.message: 'message',
  RoutineTrigger.device: 'device',
};

const _$RoutineTriggerStatusEnumEnumMap = {
  RoutineTriggerStatusEnum.pending: 'pending',
  RoutineTriggerStatusEnum.active: 'active',
  RoutineTriggerStatusEnum.error: 'error',
  RoutineTriggerStatusEnum.removing: 'removing',
};

const _$RoutineBrowserEnumEnumMap = {
  RoutineBrowserEnum.computer: 'computer',
  RoutineBrowserEnum.mine: 'mine',
  RoutineBrowserEnum.mineOrComputer: 'mine_or_computer',
};

const _$RoutineComputerEnumEnumMap = {
  RoutineComputerEnum.botComputer: 'bot_computer',
  RoutineComputerEnum.myComputer: 'my_computer',
};
