// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_capacity_days_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProviderCapacityDaysInnerCWProxy {
  ProviderCapacityDaysInner day(String day);

  ProviderCapacityDaysInner peakHourPct(int? peakHourPct);

  ProviderCapacityDaysInner peakDayPct(int? peakDayPct);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacityDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacityDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  ProviderCapacityDaysInner call({
    String day,
    int? peakHourPct,
    int? peakDayPct,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProviderCapacityDaysInner.copyWith(...)` or call `instanceOfProviderCapacityDaysInner.copyWith.fieldName(value)` for a single field.
class _$ProviderCapacityDaysInnerCWProxyImpl
    implements _$ProviderCapacityDaysInnerCWProxy {
  const _$ProviderCapacityDaysInnerCWProxyImpl(this._value);

  final ProviderCapacityDaysInner _value;

  @override
  ProviderCapacityDaysInner day(String day) => call(day: day);

  @override
  ProviderCapacityDaysInner peakHourPct(int? peakHourPct) =>
      call(peakHourPct: peakHourPct);

  @override
  ProviderCapacityDaysInner peakDayPct(int? peakDayPct) =>
      call(peakDayPct: peakDayPct);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacityDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacityDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProviderCapacityDaysInner call({
    Object? day = const $CopyWithPlaceholder(),
    Object? peakHourPct = const $CopyWithPlaceholder(),
    Object? peakDayPct = const $CopyWithPlaceholder(),
  }) {
    return ProviderCapacityDaysInner(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      peakHourPct: peakHourPct == const $CopyWithPlaceholder()
          ? _value.peakHourPct
          // ignore: cast_nullable_to_non_nullable
          : peakHourPct as int?,
      peakDayPct: peakDayPct == const $CopyWithPlaceholder()
          ? _value.peakDayPct
          // ignore: cast_nullable_to_non_nullable
          : peakDayPct as int?,
    );
  }
}

extension $ProviderCapacityDaysInnerCopyWith on ProviderCapacityDaysInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProviderCapacityDaysInner.copyWith(...)` or `instanceOfProviderCapacityDaysInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProviderCapacityDaysInnerCWProxy get copyWith =>
      _$ProviderCapacityDaysInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderCapacityDaysInner _$ProviderCapacityDaysInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ProviderCapacityDaysInner',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['day', 'peak_hour_pct', 'peak_day_pct'],
    );
    final val = ProviderCapacityDaysInner(
      day: $checkedConvert('day', (v) => v as String),
      peakHourPct: $checkedConvert(
        'peak_hour_pct',
        (v) => (v as num?)?.toInt(),
      ),
      peakDayPct: $checkedConvert('peak_day_pct', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'peakHourPct': 'peak_hour_pct',
    'peakDayPct': 'peak_day_pct',
  },
);

Map<String, dynamic> _$ProviderCapacityDaysInnerToJson(
  ProviderCapacityDaysInner instance,
) => <String, dynamic>{
  'day': instance.day,
  'peak_hour_pct': instance.peakHourPct,
  'peak_day_pct': instance.peakDayPct,
};
