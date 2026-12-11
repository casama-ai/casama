// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_nudge.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpdateNudgeCWProxy {
  UpdateNudge afterDays(int? afterDays);

  UpdateNudge snoozeDays(int? snoozeDays);

  UpdateNudge webIdleMinutes(int? webIdleMinutes);

  UpdateNudge webCheckMinutes(int? webCheckMinutes);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateNudge(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateNudge(...).copyWith(id: 12, name: "My name")
  /// ```
  UpdateNudge call({
    int? afterDays,
    int? snoozeDays,
    int? webIdleMinutes,
    int? webCheckMinutes,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUpdateNudge.copyWith(...)` or call `instanceOfUpdateNudge.copyWith.fieldName(value)` for a single field.
class _$UpdateNudgeCWProxyImpl implements _$UpdateNudgeCWProxy {
  const _$UpdateNudgeCWProxyImpl(this._value);

  final UpdateNudge _value;

  @override
  UpdateNudge afterDays(int? afterDays) => call(afterDays: afterDays);

  @override
  UpdateNudge snoozeDays(int? snoozeDays) => call(snoozeDays: snoozeDays);

  @override
  UpdateNudge webIdleMinutes(int? webIdleMinutes) =>
      call(webIdleMinutes: webIdleMinutes);

  @override
  UpdateNudge webCheckMinutes(int? webCheckMinutes) =>
      call(webCheckMinutes: webCheckMinutes);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateNudge(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateNudge(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UpdateNudge call({
    Object? afterDays = const $CopyWithPlaceholder(),
    Object? snoozeDays = const $CopyWithPlaceholder(),
    Object? webIdleMinutes = const $CopyWithPlaceholder(),
    Object? webCheckMinutes = const $CopyWithPlaceholder(),
  }) {
    return UpdateNudge(
      afterDays: afterDays == const $CopyWithPlaceholder()
          ? _value.afterDays
          // ignore: cast_nullable_to_non_nullable
          : afterDays as int?,
      snoozeDays: snoozeDays == const $CopyWithPlaceholder()
          ? _value.snoozeDays
          // ignore: cast_nullable_to_non_nullable
          : snoozeDays as int?,
      webIdleMinutes: webIdleMinutes == const $CopyWithPlaceholder()
          ? _value.webIdleMinutes
          // ignore: cast_nullable_to_non_nullable
          : webIdleMinutes as int?,
      webCheckMinutes: webCheckMinutes == const $CopyWithPlaceholder()
          ? _value.webCheckMinutes
          // ignore: cast_nullable_to_non_nullable
          : webCheckMinutes as int?,
    );
  }
}

extension $UpdateNudgeCopyWith on UpdateNudge {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUpdateNudge.copyWith(...)` or `instanceOfUpdateNudge.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpdateNudgeCWProxy get copyWith => _$UpdateNudgeCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateNudge _$UpdateNudgeFromJson(Map<String, dynamic> json) => $checkedCreate(
  'UpdateNudge',
  json,
  ($checkedConvert) {
    final val = UpdateNudge(
      afterDays: $checkedConvert('after_days', (v) => (v as num?)?.toInt()),
      snoozeDays: $checkedConvert('snooze_days', (v) => (v as num?)?.toInt()),
      webIdleMinutes: $checkedConvert(
        'web_idle_minutes',
        (v) => (v as num?)?.toInt(),
      ),
      webCheckMinutes: $checkedConvert(
        'web_check_minutes',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'afterDays': 'after_days',
    'snoozeDays': 'snooze_days',
    'webIdleMinutes': 'web_idle_minutes',
    'webCheckMinutes': 'web_check_minutes',
  },
);

Map<String, dynamic> _$UpdateNudgeToJson(UpdateNudge instance) =>
    <String, dynamic>{
      'after_days': ?instance.afterDays,
      'snooze_days': ?instance.snoozeDays,
      'web_idle_minutes': ?instance.webIdleMinutes,
      'web_check_minutes': ?instance.webCheckMinutes,
    };
