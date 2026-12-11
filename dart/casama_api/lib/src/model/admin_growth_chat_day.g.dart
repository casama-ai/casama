// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_growth_chat_day.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminGrowthChatDayCWProxy {
  AdminGrowthChatDay day(String day);

  AdminGrowthChatDay checkedMinutes(int checkedMinutes);

  AdminGrowthChatDay downMinutes(int downMinutes);

  AdminGrowthChatDay uptime(num? uptime);

  AdminGrowthChatDay worstMs(int? worstMs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthChatDay(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthChatDay(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminGrowthChatDay call({
    String day,
    int checkedMinutes,
    int downMinutes,
    num? uptime,
    int? worstMs,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminGrowthChatDay.copyWith(...)` or call `instanceOfAdminGrowthChatDay.copyWith.fieldName(value)` for a single field.
class _$AdminGrowthChatDayCWProxyImpl implements _$AdminGrowthChatDayCWProxy {
  const _$AdminGrowthChatDayCWProxyImpl(this._value);

  final AdminGrowthChatDay _value;

  @override
  AdminGrowthChatDay day(String day) => call(day: day);

  @override
  AdminGrowthChatDay checkedMinutes(int checkedMinutes) =>
      call(checkedMinutes: checkedMinutes);

  @override
  AdminGrowthChatDay downMinutes(int downMinutes) =>
      call(downMinutes: downMinutes);

  @override
  AdminGrowthChatDay uptime(num? uptime) => call(uptime: uptime);

  @override
  AdminGrowthChatDay worstMs(int? worstMs) => call(worstMs: worstMs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthChatDay(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthChatDay(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminGrowthChatDay call({
    Object? day = const $CopyWithPlaceholder(),
    Object? checkedMinutes = const $CopyWithPlaceholder(),
    Object? downMinutes = const $CopyWithPlaceholder(),
    Object? uptime = const $CopyWithPlaceholder(),
    Object? worstMs = const $CopyWithPlaceholder(),
  }) {
    return AdminGrowthChatDay(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      checkedMinutes:
          checkedMinutes == const $CopyWithPlaceholder() ||
              checkedMinutes == null
          ? _value.checkedMinutes
          // ignore: cast_nullable_to_non_nullable
          : checkedMinutes as int,
      downMinutes:
          downMinutes == const $CopyWithPlaceholder() || downMinutes == null
          ? _value.downMinutes
          // ignore: cast_nullable_to_non_nullable
          : downMinutes as int,
      uptime: uptime == const $CopyWithPlaceholder()
          ? _value.uptime
          // ignore: cast_nullable_to_non_nullable
          : uptime as num?,
      worstMs: worstMs == const $CopyWithPlaceholder()
          ? _value.worstMs
          // ignore: cast_nullable_to_non_nullable
          : worstMs as int?,
    );
  }
}

extension $AdminGrowthChatDayCopyWith on AdminGrowthChatDay {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminGrowthChatDay.copyWith(...)` or `instanceOfAdminGrowthChatDay.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminGrowthChatDayCWProxy get copyWith =>
      _$AdminGrowthChatDayCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminGrowthChatDay _$AdminGrowthChatDayFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminGrowthChatDay',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'day',
            'checked_minutes',
            'down_minutes',
            'uptime',
            'worst_ms',
          ],
        );
        final val = AdminGrowthChatDay(
          day: $checkedConvert('day', (v) => v as String),
          checkedMinutes: $checkedConvert(
            'checked_minutes',
            (v) => (v as num).toInt(),
          ),
          downMinutes: $checkedConvert(
            'down_minutes',
            (v) => (v as num).toInt(),
          ),
          uptime: $checkedConvert('uptime', (v) => v as num?),
          worstMs: $checkedConvert('worst_ms', (v) => (v as num?)?.toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'checkedMinutes': 'checked_minutes',
        'downMinutes': 'down_minutes',
        'worstMs': 'worst_ms',
      },
    );

Map<String, dynamic> _$AdminGrowthChatDayToJson(AdminGrowthChatDay instance) =>
    <String, dynamic>{
      'day': instance.day,
      'checked_minutes': instance.checkedMinutes,
      'down_minutes': instance.downMinutes,
      'uptime': instance.uptime,
      'worst_ms': instance.worstMs,
    };
