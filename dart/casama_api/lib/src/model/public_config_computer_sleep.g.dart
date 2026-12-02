// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_config_computer_sleep.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PublicConfigComputerSleepCWProxy {
  PublicConfigComputerSleep defaultIdleSleepMinutes(
    int defaultIdleSleepMinutes,
  );

  PublicConfigComputerSleep idleSleepChoices(List<int> idleSleepChoices);

  PublicConfigComputerSleep presenceIntervalSeconds(
    int presenceIntervalSeconds,
  );

  PublicConfigComputerSleep recentInputSeconds(int recentInputSeconds);

  PublicConfigComputerSleep stillWatchingSeconds(int stillWatchingSeconds);

  PublicConfigComputerSleep answerWindowSeconds(int answerWindowSeconds);

  PublicConfigComputerSleep livePoolTtlSeconds(int livePoolTtlSeconds);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PublicConfigComputerSleep(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PublicConfigComputerSleep(...).copyWith(id: 12, name: "My name")
  /// ```
  PublicConfigComputerSleep call({
    int defaultIdleSleepMinutes,
    List<int> idleSleepChoices,
    int presenceIntervalSeconds,
    int recentInputSeconds,
    int stillWatchingSeconds,
    int answerWindowSeconds,
    int livePoolTtlSeconds,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPublicConfigComputerSleep.copyWith(...)` or call `instanceOfPublicConfigComputerSleep.copyWith.fieldName(value)` for a single field.
class _$PublicConfigComputerSleepCWProxyImpl
    implements _$PublicConfigComputerSleepCWProxy {
  const _$PublicConfigComputerSleepCWProxyImpl(this._value);

  final PublicConfigComputerSleep _value;

  @override
  PublicConfigComputerSleep defaultIdleSleepMinutes(
    int defaultIdleSleepMinutes,
  ) => call(defaultIdleSleepMinutes: defaultIdleSleepMinutes);

  @override
  PublicConfigComputerSleep idleSleepChoices(List<int> idleSleepChoices) =>
      call(idleSleepChoices: idleSleepChoices);

  @override
  PublicConfigComputerSleep presenceIntervalSeconds(
    int presenceIntervalSeconds,
  ) => call(presenceIntervalSeconds: presenceIntervalSeconds);

  @override
  PublicConfigComputerSleep recentInputSeconds(int recentInputSeconds) =>
      call(recentInputSeconds: recentInputSeconds);

  @override
  PublicConfigComputerSleep stillWatchingSeconds(int stillWatchingSeconds) =>
      call(stillWatchingSeconds: stillWatchingSeconds);

  @override
  PublicConfigComputerSleep answerWindowSeconds(int answerWindowSeconds) =>
      call(answerWindowSeconds: answerWindowSeconds);

  @override
  PublicConfigComputerSleep livePoolTtlSeconds(int livePoolTtlSeconds) =>
      call(livePoolTtlSeconds: livePoolTtlSeconds);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PublicConfigComputerSleep(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PublicConfigComputerSleep(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PublicConfigComputerSleep call({
    Object? defaultIdleSleepMinutes = const $CopyWithPlaceholder(),
    Object? idleSleepChoices = const $CopyWithPlaceholder(),
    Object? presenceIntervalSeconds = const $CopyWithPlaceholder(),
    Object? recentInputSeconds = const $CopyWithPlaceholder(),
    Object? stillWatchingSeconds = const $CopyWithPlaceholder(),
    Object? answerWindowSeconds = const $CopyWithPlaceholder(),
    Object? livePoolTtlSeconds = const $CopyWithPlaceholder(),
  }) {
    return PublicConfigComputerSleep(
      defaultIdleSleepMinutes:
          defaultIdleSleepMinutes == const $CopyWithPlaceholder() ||
              defaultIdleSleepMinutes == null
          ? _value.defaultIdleSleepMinutes
          // ignore: cast_nullable_to_non_nullable
          : defaultIdleSleepMinutes as int,
      idleSleepChoices:
          idleSleepChoices == const $CopyWithPlaceholder() ||
              idleSleepChoices == null
          ? _value.idleSleepChoices
          // ignore: cast_nullable_to_non_nullable
          : idleSleepChoices as List<int>,
      presenceIntervalSeconds:
          presenceIntervalSeconds == const $CopyWithPlaceholder() ||
              presenceIntervalSeconds == null
          ? _value.presenceIntervalSeconds
          // ignore: cast_nullable_to_non_nullable
          : presenceIntervalSeconds as int,
      recentInputSeconds:
          recentInputSeconds == const $CopyWithPlaceholder() ||
              recentInputSeconds == null
          ? _value.recentInputSeconds
          // ignore: cast_nullable_to_non_nullable
          : recentInputSeconds as int,
      stillWatchingSeconds:
          stillWatchingSeconds == const $CopyWithPlaceholder() ||
              stillWatchingSeconds == null
          ? _value.stillWatchingSeconds
          // ignore: cast_nullable_to_non_nullable
          : stillWatchingSeconds as int,
      answerWindowSeconds:
          answerWindowSeconds == const $CopyWithPlaceholder() ||
              answerWindowSeconds == null
          ? _value.answerWindowSeconds
          // ignore: cast_nullable_to_non_nullable
          : answerWindowSeconds as int,
      livePoolTtlSeconds:
          livePoolTtlSeconds == const $CopyWithPlaceholder() ||
              livePoolTtlSeconds == null
          ? _value.livePoolTtlSeconds
          // ignore: cast_nullable_to_non_nullable
          : livePoolTtlSeconds as int,
    );
  }
}

extension $PublicConfigComputerSleepCopyWith on PublicConfigComputerSleep {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPublicConfigComputerSleep.copyWith(...)` or `instanceOfPublicConfigComputerSleep.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PublicConfigComputerSleepCWProxy get copyWith =>
      _$PublicConfigComputerSleepCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicConfigComputerSleep _$PublicConfigComputerSleepFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'PublicConfigComputerSleep',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'default_idle_sleep_minutes',
        'idle_sleep_choices',
        'presence_interval_seconds',
        'recent_input_seconds',
        'still_watching_seconds',
        'answer_window_seconds',
        'live_pool_ttl_seconds',
      ],
    );
    final val = PublicConfigComputerSleep(
      defaultIdleSleepMinutes: $checkedConvert(
        'default_idle_sleep_minutes',
        (v) => (v as num).toInt(),
      ),
      idleSleepChoices: $checkedConvert(
        'idle_sleep_choices',
        (v) => (v as List<dynamic>).map((e) => (e as num).toInt()).toList(),
      ),
      presenceIntervalSeconds: $checkedConvert(
        'presence_interval_seconds',
        (v) => (v as num).toInt(),
      ),
      recentInputSeconds: $checkedConvert(
        'recent_input_seconds',
        (v) => (v as num).toInt(),
      ),
      stillWatchingSeconds: $checkedConvert(
        'still_watching_seconds',
        (v) => (v as num).toInt(),
      ),
      answerWindowSeconds: $checkedConvert(
        'answer_window_seconds',
        (v) => (v as num).toInt(),
      ),
      livePoolTtlSeconds: $checkedConvert(
        'live_pool_ttl_seconds',
        (v) => (v as num).toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'defaultIdleSleepMinutes': 'default_idle_sleep_minutes',
    'idleSleepChoices': 'idle_sleep_choices',
    'presenceIntervalSeconds': 'presence_interval_seconds',
    'recentInputSeconds': 'recent_input_seconds',
    'stillWatchingSeconds': 'still_watching_seconds',
    'answerWindowSeconds': 'answer_window_seconds',
    'livePoolTtlSeconds': 'live_pool_ttl_seconds',
  },
);

Map<String, dynamic> _$PublicConfigComputerSleepToJson(
  PublicConfigComputerSleep instance,
) => <String, dynamic>{
  'default_idle_sleep_minutes': instance.defaultIdleSleepMinutes,
  'idle_sleep_choices': instance.idleSleepChoices,
  'presence_interval_seconds': instance.presenceIntervalSeconds,
  'recent_input_seconds': instance.recentInputSeconds,
  'still_watching_seconds': instance.stillWatchingSeconds,
  'answer_window_seconds': instance.answerWindowSeconds,
  'live_pool_ttl_seconds': instance.livePoolTtlSeconds,
};
