// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waitlist_stats_days_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WaitlistStatsDaysInnerCWProxy {
  WaitlistStatsDaysInner day(String day);

  WaitlistStatsDaysInner listed(int listed);

  WaitlistStatsDaysInner admitted(int admitted);

  WaitlistStatsDaysInner joined(int joined);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WaitlistStatsDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WaitlistStatsDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  WaitlistStatsDaysInner call({
    String day,
    int listed,
    int admitted,
    int joined,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWaitlistStatsDaysInner.copyWith(...)` or call `instanceOfWaitlistStatsDaysInner.copyWith.fieldName(value)` for a single field.
class _$WaitlistStatsDaysInnerCWProxyImpl
    implements _$WaitlistStatsDaysInnerCWProxy {
  const _$WaitlistStatsDaysInnerCWProxyImpl(this._value);

  final WaitlistStatsDaysInner _value;

  @override
  WaitlistStatsDaysInner day(String day) => call(day: day);

  @override
  WaitlistStatsDaysInner listed(int listed) => call(listed: listed);

  @override
  WaitlistStatsDaysInner admitted(int admitted) => call(admitted: admitted);

  @override
  WaitlistStatsDaysInner joined(int joined) => call(joined: joined);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WaitlistStatsDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WaitlistStatsDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WaitlistStatsDaysInner call({
    Object? day = const $CopyWithPlaceholder(),
    Object? listed = const $CopyWithPlaceholder(),
    Object? admitted = const $CopyWithPlaceholder(),
    Object? joined = const $CopyWithPlaceholder(),
  }) {
    return WaitlistStatsDaysInner(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      listed: listed == const $CopyWithPlaceholder() || listed == null
          ? _value.listed
          // ignore: cast_nullable_to_non_nullable
          : listed as int,
      admitted: admitted == const $CopyWithPlaceholder() || admitted == null
          ? _value.admitted
          // ignore: cast_nullable_to_non_nullable
          : admitted as int,
      joined: joined == const $CopyWithPlaceholder() || joined == null
          ? _value.joined
          // ignore: cast_nullable_to_non_nullable
          : joined as int,
    );
  }
}

extension $WaitlistStatsDaysInnerCopyWith on WaitlistStatsDaysInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWaitlistStatsDaysInner.copyWith(...)` or `instanceOfWaitlistStatsDaysInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WaitlistStatsDaysInnerCWProxy get copyWith =>
      _$WaitlistStatsDaysInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WaitlistStatsDaysInner _$WaitlistStatsDaysInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WaitlistStatsDaysInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['day', 'listed', 'admitted', 'joined']);
  final val = WaitlistStatsDaysInner(
    day: $checkedConvert('day', (v) => v as String),
    listed: $checkedConvert('listed', (v) => (v as num).toInt()),
    admitted: $checkedConvert('admitted', (v) => (v as num).toInt()),
    joined: $checkedConvert('joined', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$WaitlistStatsDaysInnerToJson(
  WaitlistStatsDaysInner instance,
) => <String, dynamic>{
  'day': instance.day,
  'listed': instance.listed,
  'admitted': instance.admitted,
  'joined': instance.joined,
};
