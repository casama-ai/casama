// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_event_list_days_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseEventListDaysInnerCWProxy {
  AbuseEventListDaysInner day(String day);

  AbuseEventListDaysInner kind(String kind);

  AbuseEventListDaysInner count(int count);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseEventListDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseEventListDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseEventListDaysInner call({String day, String kind, int count});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseEventListDaysInner.copyWith(...)` or call `instanceOfAbuseEventListDaysInner.copyWith.fieldName(value)` for a single field.
class _$AbuseEventListDaysInnerCWProxyImpl
    implements _$AbuseEventListDaysInnerCWProxy {
  const _$AbuseEventListDaysInnerCWProxyImpl(this._value);

  final AbuseEventListDaysInner _value;

  @override
  AbuseEventListDaysInner day(String day) => call(day: day);

  @override
  AbuseEventListDaysInner kind(String kind) => call(kind: kind);

  @override
  AbuseEventListDaysInner count(int count) => call(count: count);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseEventListDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseEventListDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseEventListDaysInner call({
    Object? day = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? count = const $CopyWithPlaceholder(),
  }) {
    return AbuseEventListDaysInner(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as String,
      count: count == const $CopyWithPlaceholder() || count == null
          ? _value.count
          // ignore: cast_nullable_to_non_nullable
          : count as int,
    );
  }
}

extension $AbuseEventListDaysInnerCopyWith on AbuseEventListDaysInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseEventListDaysInner.copyWith(...)` or `instanceOfAbuseEventListDaysInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseEventListDaysInnerCWProxy get copyWith =>
      _$AbuseEventListDaysInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseEventListDaysInner _$AbuseEventListDaysInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AbuseEventListDaysInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['day', 'kind', 'count']);
  final val = AbuseEventListDaysInner(
    day: $checkedConvert('day', (v) => v as String),
    kind: $checkedConvert('kind', (v) => v as String),
    count: $checkedConvert('count', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AbuseEventListDaysInnerToJson(
  AbuseEventListDaysInner instance,
) => <String, dynamic>{
  'day': instance.day,
  'kind': instance.kind,
  'count': instance.count,
};
