// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_routine_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CreateRoutineRequestCWProxy {
  CreateRoutineRequest botId(String botId);

  CreateRoutineRequest name(String name);

  CreateRoutineRequest instructions(String instructions);

  CreateRoutineRequest trigger(RoutineTrigger? trigger);

  CreateRoutineRequest scheduleCron(String? scheduleCron);

  CreateRoutineRequest runAt(DateTime? runAt);

  CreateRoutineRequest timezone(String? timezone);

  CreateRoutineRequest notify(bool? notify);

  CreateRoutineRequest events(List<String>? events);

  CreateRoutineRequest calendar(CalendarTriggerConfig? calendar);

  CreateRoutineRequest message(MessageTriggerConfig? message);

  CreateRoutineRequest device(DeviceTriggerConfig? device);

  CreateRoutineRequest appEvent(AppEventTriggerConfig? appEvent);

  CreateRoutineRequest webhook(WebhookTriggerConfig? webhook);

  CreateRoutineRequest match(List<EventMatchRule>? match);

  CreateRoutineRequest conditionMd(String? conditionMd);

  CreateRoutineRequest cooldownSeconds(int? cooldownSeconds);

  CreateRoutineRequest debounceSeconds(int? debounceSeconds);

  CreateRoutineRequest ignoreSelf(bool? ignoreSelf);

  CreateRoutineRequest endsAt(DateTime? endsAt);

  CreateRoutineRequest maxRuns(int? maxRuns);

  CreateRoutineRequest galleryId(String? galleryId);

  CreateRoutineRequest browser(CreateRoutineRequestBrowserEnum? browser);

  CreateRoutineRequest computer(CreateRoutineRequestComputerEnum? computer);

  CreateRoutineRequest usesComputer(bool? usesComputer);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CreateRoutineRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CreateRoutineRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  CreateRoutineRequest call({
    String botId,
    String name,
    String instructions,
    RoutineTrigger? trigger,
    String? scheduleCron,
    DateTime? runAt,
    String? timezone,
    bool? notify,
    List<String>? events,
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
    DateTime? endsAt,
    int? maxRuns,
    String? galleryId,
    CreateRoutineRequestBrowserEnum? browser,
    CreateRoutineRequestComputerEnum? computer,
    bool? usesComputer,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCreateRoutineRequest.copyWith(...)` or call `instanceOfCreateRoutineRequest.copyWith.fieldName(value)` for a single field.
class _$CreateRoutineRequestCWProxyImpl
    implements _$CreateRoutineRequestCWProxy {
  const _$CreateRoutineRequestCWProxyImpl(this._value);

  final CreateRoutineRequest _value;

  @override
  CreateRoutineRequest botId(String botId) => call(botId: botId);

  @override
  CreateRoutineRequest name(String name) => call(name: name);

  @override
  CreateRoutineRequest instructions(String instructions) =>
      call(instructions: instructions);

  @override
  CreateRoutineRequest trigger(RoutineTrigger? trigger) =>
      call(trigger: trigger);

  @override
  CreateRoutineRequest scheduleCron(String? scheduleCron) =>
      call(scheduleCron: scheduleCron);

  @override
  CreateRoutineRequest runAt(DateTime? runAt) => call(runAt: runAt);

  @override
  CreateRoutineRequest timezone(String? timezone) => call(timezone: timezone);

  @override
  CreateRoutineRequest notify(bool? notify) => call(notify: notify);

  @override
  CreateRoutineRequest events(List<String>? events) => call(events: events);

  @override
  CreateRoutineRequest calendar(CalendarTriggerConfig? calendar) =>
      call(calendar: calendar);

  @override
  CreateRoutineRequest message(MessageTriggerConfig? message) =>
      call(message: message);

  @override
  CreateRoutineRequest device(DeviceTriggerConfig? device) =>
      call(device: device);

  @override
  CreateRoutineRequest appEvent(AppEventTriggerConfig? appEvent) =>
      call(appEvent: appEvent);

  @override
  CreateRoutineRequest webhook(WebhookTriggerConfig? webhook) =>
      call(webhook: webhook);

  @override
  CreateRoutineRequest match(List<EventMatchRule>? match) => call(match: match);

  @override
  CreateRoutineRequest conditionMd(String? conditionMd) =>
      call(conditionMd: conditionMd);

  @override
  CreateRoutineRequest cooldownSeconds(int? cooldownSeconds) =>
      call(cooldownSeconds: cooldownSeconds);

  @override
  CreateRoutineRequest debounceSeconds(int? debounceSeconds) =>
      call(debounceSeconds: debounceSeconds);

  @override
  CreateRoutineRequest ignoreSelf(bool? ignoreSelf) =>
      call(ignoreSelf: ignoreSelf);

  @override
  CreateRoutineRequest endsAt(DateTime? endsAt) => call(endsAt: endsAt);

  @override
  CreateRoutineRequest maxRuns(int? maxRuns) => call(maxRuns: maxRuns);

  @override
  CreateRoutineRequest galleryId(String? galleryId) =>
      call(galleryId: galleryId);

  @override
  CreateRoutineRequest browser(CreateRoutineRequestBrowserEnum? browser) =>
      call(browser: browser);

  @override
  CreateRoutineRequest computer(CreateRoutineRequestComputerEnum? computer) =>
      call(computer: computer);

  @override
  CreateRoutineRequest usesComputer(bool? usesComputer) =>
      call(usesComputer: usesComputer);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CreateRoutineRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CreateRoutineRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  CreateRoutineRequest call({
    Object? botId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? instructions = const $CopyWithPlaceholder(),
    Object? trigger = const $CopyWithPlaceholder(),
    Object? scheduleCron = const $CopyWithPlaceholder(),
    Object? runAt = const $CopyWithPlaceholder(),
    Object? timezone = const $CopyWithPlaceholder(),
    Object? notify = const $CopyWithPlaceholder(),
    Object? events = const $CopyWithPlaceholder(),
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
    Object? endsAt = const $CopyWithPlaceholder(),
    Object? maxRuns = const $CopyWithPlaceholder(),
    Object? galleryId = const $CopyWithPlaceholder(),
    Object? browser = const $CopyWithPlaceholder(),
    Object? computer = const $CopyWithPlaceholder(),
    Object? usesComputer = const $CopyWithPlaceholder(),
  }) {
    return CreateRoutineRequest(
      botId: botId == const $CopyWithPlaceholder() || botId == null
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      instructions:
          instructions == const $CopyWithPlaceholder() || instructions == null
          ? _value.instructions
          // ignore: cast_nullable_to_non_nullable
          : instructions as String,
      trigger: trigger == const $CopyWithPlaceholder()
          ? _value.trigger
          // ignore: cast_nullable_to_non_nullable
          : trigger as RoutineTrigger?,
      scheduleCron: scheduleCron == const $CopyWithPlaceholder()
          ? _value.scheduleCron
          // ignore: cast_nullable_to_non_nullable
          : scheduleCron as String?,
      runAt: runAt == const $CopyWithPlaceholder()
          ? _value.runAt
          // ignore: cast_nullable_to_non_nullable
          : runAt as DateTime?,
      timezone: timezone == const $CopyWithPlaceholder()
          ? _value.timezone
          // ignore: cast_nullable_to_non_nullable
          : timezone as String?,
      notify: notify == const $CopyWithPlaceholder()
          ? _value.notify
          // ignore: cast_nullable_to_non_nullable
          : notify as bool?,
      events: events == const $CopyWithPlaceholder()
          ? _value.events
          // ignore: cast_nullable_to_non_nullable
          : events as List<String>?,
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
      endsAt: endsAt == const $CopyWithPlaceholder()
          ? _value.endsAt
          // ignore: cast_nullable_to_non_nullable
          : endsAt as DateTime?,
      maxRuns: maxRuns == const $CopyWithPlaceholder()
          ? _value.maxRuns
          // ignore: cast_nullable_to_non_nullable
          : maxRuns as int?,
      galleryId: galleryId == const $CopyWithPlaceholder()
          ? _value.galleryId
          // ignore: cast_nullable_to_non_nullable
          : galleryId as String?,
      browser: browser == const $CopyWithPlaceholder()
          ? _value.browser
          // ignore: cast_nullable_to_non_nullable
          : browser as CreateRoutineRequestBrowserEnum?,
      computer: computer == const $CopyWithPlaceholder()
          ? _value.computer
          // ignore: cast_nullable_to_non_nullable
          : computer as CreateRoutineRequestComputerEnum?,
      usesComputer: usesComputer == const $CopyWithPlaceholder()
          ? _value.usesComputer
          // ignore: cast_nullable_to_non_nullable
          : usesComputer as bool?,
    );
  }
}

extension $CreateRoutineRequestCopyWith on CreateRoutineRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCreateRoutineRequest.copyWith(...)` or `instanceOfCreateRoutineRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CreateRoutineRequestCWProxy get copyWith =>
      _$CreateRoutineRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateRoutineRequest _$CreateRoutineRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'CreateRoutineRequest',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['bot_id', 'name', 'instructions']);
    final val = CreateRoutineRequest(
      botId: $checkedConvert('bot_id', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      instructions: $checkedConvert('instructions', (v) => v as String),
      trigger: $checkedConvert(
        'trigger',
        (v) => $enumDecodeNullable(_$RoutineTriggerEnumMap, v),
      ),
      scheduleCron: $checkedConvert('schedule_cron', (v) => v as String?),
      runAt: $checkedConvert(
        'run_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      timezone: $checkedConvert('timezone', (v) => v as String?),
      notify: $checkedConvert('notify', (v) => v as bool?),
      events: $checkedConvert(
        'events',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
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
      endsAt: $checkedConvert(
        'ends_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      maxRuns: $checkedConvert('max_runs', (v) => (v as num?)?.toInt()),
      galleryId: $checkedConvert('gallery_id', (v) => v as String?),
      browser: $checkedConvert(
        'browser',
        (v) => $enumDecodeNullable(_$CreateRoutineRequestBrowserEnumEnumMap, v),
      ),
      computer: $checkedConvert(
        'computer',
        (v) =>
            $enumDecodeNullable(_$CreateRoutineRequestComputerEnumEnumMap, v),
      ),
      usesComputer: $checkedConvert('uses_computer', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'botId': 'bot_id',
    'scheduleCron': 'schedule_cron',
    'runAt': 'run_at',
    'appEvent': 'app_event',
    'conditionMd': 'condition_md',
    'cooldownSeconds': 'cooldown_seconds',
    'debounceSeconds': 'debounce_seconds',
    'ignoreSelf': 'ignore_self',
    'endsAt': 'ends_at',
    'maxRuns': 'max_runs',
    'galleryId': 'gallery_id',
    'usesComputer': 'uses_computer',
  },
);

Map<String, dynamic> _$CreateRoutineRequestToJson(
  CreateRoutineRequest instance,
) => <String, dynamic>{
  'bot_id': instance.botId,
  'name': instance.name,
  'instructions': instance.instructions,
  'trigger': ?_$RoutineTriggerEnumMap[instance.trigger],
  'schedule_cron': ?instance.scheduleCron,
  'run_at': ?instance.runAt?.toIso8601String(),
  'timezone': ?instance.timezone,
  'notify': ?instance.notify,
  'events': ?instance.events,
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
  'ends_at': ?instance.endsAt?.toIso8601String(),
  'max_runs': ?instance.maxRuns,
  'gallery_id': ?instance.galleryId,
  'browser': ?_$CreateRoutineRequestBrowserEnumEnumMap[instance.browser],
  'computer': ?_$CreateRoutineRequestComputerEnumEnumMap[instance.computer],
  'uses_computer': ?instance.usesComputer,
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

const _$CreateRoutineRequestBrowserEnumEnumMap = {
  CreateRoutineRequestBrowserEnum.computer: 'computer',
  CreateRoutineRequestBrowserEnum.mine: 'mine',
  CreateRoutineRequestBrowserEnum.mineOrComputer: 'mine_or_computer',
};

const _$CreateRoutineRequestComputerEnumEnumMap = {
  CreateRoutineRequestComputerEnum.botComputer: 'bot_computer',
  CreateRoutineRequestComputerEnum.myComputer: 'my_computer',
};
