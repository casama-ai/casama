// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_routine_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpdateRoutineRequestCWProxy {
  UpdateRoutineRequest name(String? name);

  UpdateRoutineRequest instructions(String? instructions);

  UpdateRoutineRequest scheduleCron(String? scheduleCron);

  UpdateRoutineRequest runAt(DateTime? runAt);

  UpdateRoutineRequest timezone(String? timezone);

  UpdateRoutineRequest notify(bool? notify);

  UpdateRoutineRequest enabled(bool? enabled);

  UpdateRoutineRequest endsAt(DateTime? endsAt);

  UpdateRoutineRequest maxRuns(int? maxRuns);

  UpdateRoutineRequest browser(UpdateRoutineRequestBrowserEnum? browser);

  UpdateRoutineRequest computer(UpdateRoutineRequestComputerEnum? computer);

  UpdateRoutineRequest usesComputer(bool? usesComputer);

  UpdateRoutineRequest events(List<String>? events);

  UpdateRoutineRequest calendar(CalendarTriggerConfig? calendar);

  UpdateRoutineRequest message(MessageTriggerConfig? message);

  UpdateRoutineRequest device(DeviceTriggerConfig? device);

  UpdateRoutineRequest appEvent(AppEventTriggerConfig? appEvent);

  UpdateRoutineRequest webhook(WebhookTriggerConfig? webhook);

  UpdateRoutineRequest match(List<EventMatchRule>? match);

  UpdateRoutineRequest conditionMd(String? conditionMd);

  UpdateRoutineRequest cooldownSeconds(int? cooldownSeconds);

  UpdateRoutineRequest debounceSeconds(int? debounceSeconds);

  UpdateRoutineRequest ignoreSelf(bool? ignoreSelf);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateRoutineRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateRoutineRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  UpdateRoutineRequest call({
    String? name,
    String? instructions,
    String? scheduleCron,
    DateTime? runAt,
    String? timezone,
    bool? notify,
    bool? enabled,
    DateTime? endsAt,
    int? maxRuns,
    UpdateRoutineRequestBrowserEnum? browser,
    UpdateRoutineRequestComputerEnum? computer,
    bool? usesComputer,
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
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUpdateRoutineRequest.copyWith(...)` or call `instanceOfUpdateRoutineRequest.copyWith.fieldName(value)` for a single field.
class _$UpdateRoutineRequestCWProxyImpl
    implements _$UpdateRoutineRequestCWProxy {
  const _$UpdateRoutineRequestCWProxyImpl(this._value);

  final UpdateRoutineRequest _value;

  @override
  UpdateRoutineRequest name(String? name) => call(name: name);

  @override
  UpdateRoutineRequest instructions(String? instructions) =>
      call(instructions: instructions);

  @override
  UpdateRoutineRequest scheduleCron(String? scheduleCron) =>
      call(scheduleCron: scheduleCron);

  @override
  UpdateRoutineRequest runAt(DateTime? runAt) => call(runAt: runAt);

  @override
  UpdateRoutineRequest timezone(String? timezone) => call(timezone: timezone);

  @override
  UpdateRoutineRequest notify(bool? notify) => call(notify: notify);

  @override
  UpdateRoutineRequest enabled(bool? enabled) => call(enabled: enabled);

  @override
  UpdateRoutineRequest endsAt(DateTime? endsAt) => call(endsAt: endsAt);

  @override
  UpdateRoutineRequest maxRuns(int? maxRuns) => call(maxRuns: maxRuns);

  @override
  UpdateRoutineRequest browser(UpdateRoutineRequestBrowserEnum? browser) =>
      call(browser: browser);

  @override
  UpdateRoutineRequest computer(UpdateRoutineRequestComputerEnum? computer) =>
      call(computer: computer);

  @override
  UpdateRoutineRequest usesComputer(bool? usesComputer) =>
      call(usesComputer: usesComputer);

  @override
  UpdateRoutineRequest events(List<String>? events) => call(events: events);

  @override
  UpdateRoutineRequest calendar(CalendarTriggerConfig? calendar) =>
      call(calendar: calendar);

  @override
  UpdateRoutineRequest message(MessageTriggerConfig? message) =>
      call(message: message);

  @override
  UpdateRoutineRequest device(DeviceTriggerConfig? device) =>
      call(device: device);

  @override
  UpdateRoutineRequest appEvent(AppEventTriggerConfig? appEvent) =>
      call(appEvent: appEvent);

  @override
  UpdateRoutineRequest webhook(WebhookTriggerConfig? webhook) =>
      call(webhook: webhook);

  @override
  UpdateRoutineRequest match(List<EventMatchRule>? match) => call(match: match);

  @override
  UpdateRoutineRequest conditionMd(String? conditionMd) =>
      call(conditionMd: conditionMd);

  @override
  UpdateRoutineRequest cooldownSeconds(int? cooldownSeconds) =>
      call(cooldownSeconds: cooldownSeconds);

  @override
  UpdateRoutineRequest debounceSeconds(int? debounceSeconds) =>
      call(debounceSeconds: debounceSeconds);

  @override
  UpdateRoutineRequest ignoreSelf(bool? ignoreSelf) =>
      call(ignoreSelf: ignoreSelf);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateRoutineRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateRoutineRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UpdateRoutineRequest call({
    Object? name = const $CopyWithPlaceholder(),
    Object? instructions = const $CopyWithPlaceholder(),
    Object? scheduleCron = const $CopyWithPlaceholder(),
    Object? runAt = const $CopyWithPlaceholder(),
    Object? timezone = const $CopyWithPlaceholder(),
    Object? notify = const $CopyWithPlaceholder(),
    Object? enabled = const $CopyWithPlaceholder(),
    Object? endsAt = const $CopyWithPlaceholder(),
    Object? maxRuns = const $CopyWithPlaceholder(),
    Object? browser = const $CopyWithPlaceholder(),
    Object? computer = const $CopyWithPlaceholder(),
    Object? usesComputer = const $CopyWithPlaceholder(),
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
  }) {
    return UpdateRoutineRequest(
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      instructions: instructions == const $CopyWithPlaceholder()
          ? _value.instructions
          // ignore: cast_nullable_to_non_nullable
          : instructions as String?,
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
      enabled: enabled == const $CopyWithPlaceholder()
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool?,
      endsAt: endsAt == const $CopyWithPlaceholder()
          ? _value.endsAt
          // ignore: cast_nullable_to_non_nullable
          : endsAt as DateTime?,
      maxRuns: maxRuns == const $CopyWithPlaceholder()
          ? _value.maxRuns
          // ignore: cast_nullable_to_non_nullable
          : maxRuns as int?,
      browser: browser == const $CopyWithPlaceholder()
          ? _value.browser
          // ignore: cast_nullable_to_non_nullable
          : browser as UpdateRoutineRequestBrowserEnum?,
      computer: computer == const $CopyWithPlaceholder()
          ? _value.computer
          // ignore: cast_nullable_to_non_nullable
          : computer as UpdateRoutineRequestComputerEnum?,
      usesComputer: usesComputer == const $CopyWithPlaceholder()
          ? _value.usesComputer
          // ignore: cast_nullable_to_non_nullable
          : usesComputer as bool?,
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
    );
  }
}

extension $UpdateRoutineRequestCopyWith on UpdateRoutineRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUpdateRoutineRequest.copyWith(...)` or `instanceOfUpdateRoutineRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpdateRoutineRequestCWProxy get copyWith =>
      _$UpdateRoutineRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateRoutineRequest _$UpdateRoutineRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'UpdateRoutineRequest',
  json,
  ($checkedConvert) {
    final val = UpdateRoutineRequest(
      name: $checkedConvert('name', (v) => v as String?),
      instructions: $checkedConvert('instructions', (v) => v as String?),
      scheduleCron: $checkedConvert('schedule_cron', (v) => v as String?),
      runAt: $checkedConvert(
        'run_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      timezone: $checkedConvert('timezone', (v) => v as String?),
      notify: $checkedConvert('notify', (v) => v as bool?),
      enabled: $checkedConvert('enabled', (v) => v as bool?),
      endsAt: $checkedConvert(
        'ends_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      maxRuns: $checkedConvert('max_runs', (v) => (v as num?)?.toInt()),
      browser: $checkedConvert(
        'browser',
        (v) => $enumDecodeNullable(_$UpdateRoutineRequestBrowserEnumEnumMap, v),
      ),
      computer: $checkedConvert(
        'computer',
        (v) =>
            $enumDecodeNullable(_$UpdateRoutineRequestComputerEnumEnumMap, v),
      ),
      usesComputer: $checkedConvert('uses_computer', (v) => v as bool?),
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
    );
    return val;
  },
  fieldKeyMap: const {
    'scheduleCron': 'schedule_cron',
    'runAt': 'run_at',
    'endsAt': 'ends_at',
    'maxRuns': 'max_runs',
    'usesComputer': 'uses_computer',
    'appEvent': 'app_event',
    'conditionMd': 'condition_md',
    'cooldownSeconds': 'cooldown_seconds',
    'debounceSeconds': 'debounce_seconds',
    'ignoreSelf': 'ignore_self',
  },
);

Map<String, dynamic> _$UpdateRoutineRequestToJson(
  UpdateRoutineRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'instructions': ?instance.instructions,
  'schedule_cron': ?instance.scheduleCron,
  'run_at': ?instance.runAt?.toIso8601String(),
  'timezone': ?instance.timezone,
  'notify': ?instance.notify,
  'enabled': ?instance.enabled,
  'ends_at': ?instance.endsAt?.toIso8601String(),
  'max_runs': ?instance.maxRuns,
  'browser': ?_$UpdateRoutineRequestBrowserEnumEnumMap[instance.browser],
  'computer': ?_$UpdateRoutineRequestComputerEnumEnumMap[instance.computer],
  'uses_computer': ?instance.usesComputer,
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
};

const _$UpdateRoutineRequestBrowserEnumEnumMap = {
  UpdateRoutineRequestBrowserEnum.computer: 'computer',
  UpdateRoutineRequestBrowserEnum.mine: 'mine',
  UpdateRoutineRequestBrowserEnum.mineOrComputer: 'mine_or_computer',
};

const _$UpdateRoutineRequestComputerEnumEnumMap = {
  UpdateRoutineRequestComputerEnum.botComputer: 'bot_computer',
  UpdateRoutineRequestComputerEnum.myComputer: 'my_computer',
};
