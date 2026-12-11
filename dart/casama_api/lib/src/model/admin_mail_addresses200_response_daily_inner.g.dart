// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_mail_addresses200_response_daily_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminMailAddresses200ResponseDailyInnerCWProxy {
  AdminMailAddresses200ResponseDailyInner day(String day);

  AdminMailAddresses200ResponseDailyInner sent(int sent);

  AdminMailAddresses200ResponseDailyInner bounced(int bounced);

  AdminMailAddresses200ResponseDailyInner complained(int complained);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminMailAddresses200ResponseDailyInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminMailAddresses200ResponseDailyInner(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminMailAddresses200ResponseDailyInner call({
    String day,
    int sent,
    int bounced,
    int complained,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminMailAddresses200ResponseDailyInner.copyWith(...)` or call `instanceOfAdminMailAddresses200ResponseDailyInner.copyWith.fieldName(value)` for a single field.
class _$AdminMailAddresses200ResponseDailyInnerCWProxyImpl
    implements _$AdminMailAddresses200ResponseDailyInnerCWProxy {
  const _$AdminMailAddresses200ResponseDailyInnerCWProxyImpl(this._value);

  final AdminMailAddresses200ResponseDailyInner _value;

  @override
  AdminMailAddresses200ResponseDailyInner day(String day) => call(day: day);

  @override
  AdminMailAddresses200ResponseDailyInner sent(int sent) => call(sent: sent);

  @override
  AdminMailAddresses200ResponseDailyInner bounced(int bounced) =>
      call(bounced: bounced);

  @override
  AdminMailAddresses200ResponseDailyInner complained(int complained) =>
      call(complained: complained);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminMailAddresses200ResponseDailyInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminMailAddresses200ResponseDailyInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminMailAddresses200ResponseDailyInner call({
    Object? day = const $CopyWithPlaceholder(),
    Object? sent = const $CopyWithPlaceholder(),
    Object? bounced = const $CopyWithPlaceholder(),
    Object? complained = const $CopyWithPlaceholder(),
  }) {
    return AdminMailAddresses200ResponseDailyInner(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      sent: sent == const $CopyWithPlaceholder() || sent == null
          ? _value.sent
          // ignore: cast_nullable_to_non_nullable
          : sent as int,
      bounced: bounced == const $CopyWithPlaceholder() || bounced == null
          ? _value.bounced
          // ignore: cast_nullable_to_non_nullable
          : bounced as int,
      complained:
          complained == const $CopyWithPlaceholder() || complained == null
          ? _value.complained
          // ignore: cast_nullable_to_non_nullable
          : complained as int,
    );
  }
}

extension $AdminMailAddresses200ResponseDailyInnerCopyWith
    on AdminMailAddresses200ResponseDailyInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminMailAddresses200ResponseDailyInner.copyWith(...)` or `instanceOfAdminMailAddresses200ResponseDailyInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminMailAddresses200ResponseDailyInnerCWProxy get copyWith =>
      _$AdminMailAddresses200ResponseDailyInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminMailAddresses200ResponseDailyInner
_$AdminMailAddresses200ResponseDailyInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminMailAddresses200ResponseDailyInner', json, (
      $checkedConvert,
    ) {
      $checkKeys(
        json,
        requiredKeys: const ['day', 'sent', 'bounced', 'complained'],
      );
      final val = AdminMailAddresses200ResponseDailyInner(
        day: $checkedConvert('day', (v) => v as String),
        sent: $checkedConvert('sent', (v) => (v as num).toInt()),
        bounced: $checkedConvert('bounced', (v) => (v as num).toInt()),
        complained: $checkedConvert('complained', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AdminMailAddresses200ResponseDailyInnerToJson(
  AdminMailAddresses200ResponseDailyInner instance,
) => <String, dynamic>{
  'day': instance.day,
  'sent': instance.sent,
  'bounced': instance.bounced,
  'complained': instance.complained,
};
