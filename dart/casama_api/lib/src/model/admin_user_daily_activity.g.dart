// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_daily_activity.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserDailyActivityCWProxy {
  AdminUserDailyActivity date(String date);

  AdminUserDailyActivity messages(int messages);

  AdminUserDailyActivity costUsd(num costUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDailyActivity(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDailyActivity(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserDailyActivity call({String date, int messages, num costUsd});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserDailyActivity.copyWith(...)` or call `instanceOfAdminUserDailyActivity.copyWith.fieldName(value)` for a single field.
class _$AdminUserDailyActivityCWProxyImpl
    implements _$AdminUserDailyActivityCWProxy {
  const _$AdminUserDailyActivityCWProxyImpl(this._value);

  final AdminUserDailyActivity _value;

  @override
  AdminUserDailyActivity date(String date) => call(date: date);

  @override
  AdminUserDailyActivity messages(int messages) => call(messages: messages);

  @override
  AdminUserDailyActivity costUsd(num costUsd) => call(costUsd: costUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDailyActivity(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDailyActivity(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserDailyActivity call({
    Object? date = const $CopyWithPlaceholder(),
    Object? messages = const $CopyWithPlaceholder(),
    Object? costUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminUserDailyActivity(
      date: date == const $CopyWithPlaceholder() || date == null
          ? _value.date
          // ignore: cast_nullable_to_non_nullable
          : date as String,
      messages: messages == const $CopyWithPlaceholder() || messages == null
          ? _value.messages
          // ignore: cast_nullable_to_non_nullable
          : messages as int,
      costUsd: costUsd == const $CopyWithPlaceholder() || costUsd == null
          ? _value.costUsd
          // ignore: cast_nullable_to_non_nullable
          : costUsd as num,
    );
  }
}

extension $AdminUserDailyActivityCopyWith on AdminUserDailyActivity {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserDailyActivity.copyWith(...)` or `instanceOfAdminUserDailyActivity.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserDailyActivityCWProxy get copyWith =>
      _$AdminUserDailyActivityCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserDailyActivity _$AdminUserDailyActivityFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserDailyActivity', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['date', 'messages', 'cost_usd']);
  final val = AdminUserDailyActivity(
    date: $checkedConvert('date', (v) => v as String),
    messages: $checkedConvert('messages', (v) => (v as num).toInt()),
    costUsd: $checkedConvert('cost_usd', (v) => v as num),
  );
  return val;
}, fieldKeyMap: const {'costUsd': 'cost_usd'});

Map<String, dynamic> _$AdminUserDailyActivityToJson(
  AdminUserDailyActivity instance,
) => <String, dynamic>{
  'date': instance.date,
  'messages': instance.messages,
  'cost_usd': instance.costUsd,
};
