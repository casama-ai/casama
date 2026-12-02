// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_alarm.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProviderAlarmCWProxy {
  ProviderAlarm level(int level);

  ProviderAlarm startedAt(String? startedAt);

  ProviderAlarm lastPushAt(String? lastPushAt);

  ProviderAlarm snoozedUntil(String? snoozedUntil);

  ProviderAlarm endedAt(String? endedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderAlarm(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderAlarm(...).copyWith(id: 12, name: "My name")
  /// ```
  ProviderAlarm call({
    int level,
    String? startedAt,
    String? lastPushAt,
    String? snoozedUntil,
    String? endedAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProviderAlarm.copyWith(...)` or call `instanceOfProviderAlarm.copyWith.fieldName(value)` for a single field.
class _$ProviderAlarmCWProxyImpl implements _$ProviderAlarmCWProxy {
  const _$ProviderAlarmCWProxyImpl(this._value);

  final ProviderAlarm _value;

  @override
  ProviderAlarm level(int level) => call(level: level);

  @override
  ProviderAlarm startedAt(String? startedAt) => call(startedAt: startedAt);

  @override
  ProviderAlarm lastPushAt(String? lastPushAt) => call(lastPushAt: lastPushAt);

  @override
  ProviderAlarm snoozedUntil(String? snoozedUntil) =>
      call(snoozedUntil: snoozedUntil);

  @override
  ProviderAlarm endedAt(String? endedAt) => call(endedAt: endedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderAlarm(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderAlarm(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProviderAlarm call({
    Object? level = const $CopyWithPlaceholder(),
    Object? startedAt = const $CopyWithPlaceholder(),
    Object? lastPushAt = const $CopyWithPlaceholder(),
    Object? snoozedUntil = const $CopyWithPlaceholder(),
    Object? endedAt = const $CopyWithPlaceholder(),
  }) {
    return ProviderAlarm(
      level: level == const $CopyWithPlaceholder() || level == null
          ? _value.level
          // ignore: cast_nullable_to_non_nullable
          : level as int,
      startedAt: startedAt == const $CopyWithPlaceholder()
          ? _value.startedAt
          // ignore: cast_nullable_to_non_nullable
          : startedAt as String?,
      lastPushAt: lastPushAt == const $CopyWithPlaceholder()
          ? _value.lastPushAt
          // ignore: cast_nullable_to_non_nullable
          : lastPushAt as String?,
      snoozedUntil: snoozedUntil == const $CopyWithPlaceholder()
          ? _value.snoozedUntil
          // ignore: cast_nullable_to_non_nullable
          : snoozedUntil as String?,
      endedAt: endedAt == const $CopyWithPlaceholder()
          ? _value.endedAt
          // ignore: cast_nullable_to_non_nullable
          : endedAt as String?,
    );
  }
}

extension $ProviderAlarmCopyWith on ProviderAlarm {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProviderAlarm.copyWith(...)` or `instanceOfProviderAlarm.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProviderAlarmCWProxy get copyWith => _$ProviderAlarmCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderAlarm _$ProviderAlarmFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ProviderAlarm',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'level',
            'started_at',
            'last_push_at',
            'snoozed_until',
            'ended_at',
          ],
        );
        final val = ProviderAlarm(
          level: $checkedConvert('level', (v) => (v as num).toInt()),
          startedAt: $checkedConvert('started_at', (v) => v as String?),
          lastPushAt: $checkedConvert('last_push_at', (v) => v as String?),
          snoozedUntil: $checkedConvert('snoozed_until', (v) => v as String?),
          endedAt: $checkedConvert('ended_at', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'startedAt': 'started_at',
        'lastPushAt': 'last_push_at',
        'snoozedUntil': 'snoozed_until',
        'endedAt': 'ended_at',
      },
    );

Map<String, dynamic> _$ProviderAlarmToJson(ProviderAlarm instance) =>
    <String, dynamic>{
      'level': instance.level,
      'started_at': instance.startedAt,
      'last_push_at': instance.lastPushAt,
      'snoozed_until': instance.snoozedUntil,
      'ended_at': instance.endedAt,
    };
