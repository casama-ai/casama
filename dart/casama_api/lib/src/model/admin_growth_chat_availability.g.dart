// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_growth_chat_availability.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminGrowthChatAvailabilityCWProxy {
  AdminGrowthChatAvailability uptime(num? uptime);

  AdminGrowthChatAvailability checkedMinutes(int checkedMinutes);

  AdminGrowthChatAvailability downMinutes(int downMinutes);

  AdminGrowthChatAvailability days(List<AdminGrowthChatDay> days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthChatAvailability(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthChatAvailability(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminGrowthChatAvailability call({
    num? uptime,
    int checkedMinutes,
    int downMinutes,
    List<AdminGrowthChatDay> days,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminGrowthChatAvailability.copyWith(...)` or call `instanceOfAdminGrowthChatAvailability.copyWith.fieldName(value)` for a single field.
class _$AdminGrowthChatAvailabilityCWProxyImpl
    implements _$AdminGrowthChatAvailabilityCWProxy {
  const _$AdminGrowthChatAvailabilityCWProxyImpl(this._value);

  final AdminGrowthChatAvailability _value;

  @override
  AdminGrowthChatAvailability uptime(num? uptime) => call(uptime: uptime);

  @override
  AdminGrowthChatAvailability checkedMinutes(int checkedMinutes) =>
      call(checkedMinutes: checkedMinutes);

  @override
  AdminGrowthChatAvailability downMinutes(int downMinutes) =>
      call(downMinutes: downMinutes);

  @override
  AdminGrowthChatAvailability days(List<AdminGrowthChatDay> days) =>
      call(days: days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthChatAvailability(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthChatAvailability(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminGrowthChatAvailability call({
    Object? uptime = const $CopyWithPlaceholder(),
    Object? checkedMinutes = const $CopyWithPlaceholder(),
    Object? downMinutes = const $CopyWithPlaceholder(),
    Object? days = const $CopyWithPlaceholder(),
  }) {
    return AdminGrowthChatAvailability(
      uptime: uptime == const $CopyWithPlaceholder()
          ? _value.uptime
          // ignore: cast_nullable_to_non_nullable
          : uptime as num?,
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
      days: days == const $CopyWithPlaceholder() || days == null
          ? _value.days
          // ignore: cast_nullable_to_non_nullable
          : days as List<AdminGrowthChatDay>,
    );
  }
}

extension $AdminGrowthChatAvailabilityCopyWith on AdminGrowthChatAvailability {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminGrowthChatAvailability.copyWith(...)` or `instanceOfAdminGrowthChatAvailability.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminGrowthChatAvailabilityCWProxy get copyWith =>
      _$AdminGrowthChatAvailabilityCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminGrowthChatAvailability _$AdminGrowthChatAvailabilityFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminGrowthChatAvailability',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['uptime', 'checked_minutes', 'down_minutes', 'days'],
    );
    final val = AdminGrowthChatAvailability(
      uptime: $checkedConvert('uptime', (v) => v as num?),
      checkedMinutes: $checkedConvert(
        'checked_minutes',
        (v) => (v as num).toInt(),
      ),
      downMinutes: $checkedConvert('down_minutes', (v) => (v as num).toInt()),
      days: $checkedConvert(
        'days',
        (v) => (v as List<dynamic>)
            .map((e) => AdminGrowthChatDay.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'checkedMinutes': 'checked_minutes',
    'downMinutes': 'down_minutes',
  },
);

Map<String, dynamic> _$AdminGrowthChatAvailabilityToJson(
  AdminGrowthChatAvailability instance,
) => <String, dynamic>{
  'uptime': instance.uptime,
  'checked_minutes': instance.checkedMinutes,
  'down_minutes': instance.downMinutes,
  'days': instance.days.map((e) => e.toJson()).toList(),
};
