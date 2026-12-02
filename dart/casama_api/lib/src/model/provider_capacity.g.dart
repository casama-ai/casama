// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_capacity.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProviderCapacityCWProxy {
  ProviderCapacity provider(String provider);

  ProviderCapacity name(String name);

  ProviderCapacity latest(ProviderCapacityLatest? latest);

  ProviderCapacity alarm(ProviderAlarm alarm);

  ProviderCapacity refusals24h(
    List<ProviderCapacityRefusals24hInner> refusals24h,
  );

  ProviderCapacity refusals7d(int refusals7d);

  ProviderCapacity startTimes7d(
    List<ProviderCapacityStartTimes7dInner> startTimes7d,
  );

  ProviderCapacity days(List<ProviderCapacityDaysInner> days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacity(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacity(...).copyWith(id: 12, name: "My name")
  /// ```
  ProviderCapacity call({
    String provider,
    String name,
    ProviderCapacityLatest? latest,
    ProviderAlarm alarm,
    List<ProviderCapacityRefusals24hInner> refusals24h,
    int refusals7d,
    List<ProviderCapacityStartTimes7dInner> startTimes7d,
    List<ProviderCapacityDaysInner> days,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProviderCapacity.copyWith(...)` or call `instanceOfProviderCapacity.copyWith.fieldName(value)` for a single field.
class _$ProviderCapacityCWProxyImpl implements _$ProviderCapacityCWProxy {
  const _$ProviderCapacityCWProxyImpl(this._value);

  final ProviderCapacity _value;

  @override
  ProviderCapacity provider(String provider) => call(provider: provider);

  @override
  ProviderCapacity name(String name) => call(name: name);

  @override
  ProviderCapacity latest(ProviderCapacityLatest? latest) =>
      call(latest: latest);

  @override
  ProviderCapacity alarm(ProviderAlarm alarm) => call(alarm: alarm);

  @override
  ProviderCapacity refusals24h(
    List<ProviderCapacityRefusals24hInner> refusals24h,
  ) => call(refusals24h: refusals24h);

  @override
  ProviderCapacity refusals7d(int refusals7d) => call(refusals7d: refusals7d);

  @override
  ProviderCapacity startTimes7d(
    List<ProviderCapacityStartTimes7dInner> startTimes7d,
  ) => call(startTimes7d: startTimes7d);

  @override
  ProviderCapacity days(List<ProviderCapacityDaysInner> days) =>
      call(days: days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderCapacity(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderCapacity(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProviderCapacity call({
    Object? provider = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? latest = const $CopyWithPlaceholder(),
    Object? alarm = const $CopyWithPlaceholder(),
    Object? refusals24h = const $CopyWithPlaceholder(),
    Object? refusals7d = const $CopyWithPlaceholder(),
    Object? startTimes7d = const $CopyWithPlaceholder(),
    Object? days = const $CopyWithPlaceholder(),
  }) {
    return ProviderCapacity(
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      latest: latest == const $CopyWithPlaceholder()
          ? _value.latest
          // ignore: cast_nullable_to_non_nullable
          : latest as ProviderCapacityLatest?,
      alarm: alarm == const $CopyWithPlaceholder() || alarm == null
          ? _value.alarm
          // ignore: cast_nullable_to_non_nullable
          : alarm as ProviderAlarm,
      refusals24h:
          refusals24h == const $CopyWithPlaceholder() || refusals24h == null
          ? _value.refusals24h
          // ignore: cast_nullable_to_non_nullable
          : refusals24h as List<ProviderCapacityRefusals24hInner>,
      refusals7d:
          refusals7d == const $CopyWithPlaceholder() || refusals7d == null
          ? _value.refusals7d
          // ignore: cast_nullable_to_non_nullable
          : refusals7d as int,
      startTimes7d:
          startTimes7d == const $CopyWithPlaceholder() || startTimes7d == null
          ? _value.startTimes7d
          // ignore: cast_nullable_to_non_nullable
          : startTimes7d as List<ProviderCapacityStartTimes7dInner>,
      days: days == const $CopyWithPlaceholder() || days == null
          ? _value.days
          // ignore: cast_nullable_to_non_nullable
          : days as List<ProviderCapacityDaysInner>,
    );
  }
}

extension $ProviderCapacityCopyWith on ProviderCapacity {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProviderCapacity.copyWith(...)` or `instanceOfProviderCapacity.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProviderCapacityCWProxy get copyWith => _$ProviderCapacityCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderCapacity _$ProviderCapacityFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ProviderCapacity',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'provider',
            'name',
            'latest',
            'alarm',
            'refusals_24h',
            'refusals_7d',
            'start_times_7d',
            'days',
          ],
        );
        final val = ProviderCapacity(
          provider: $checkedConvert('provider', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          latest: $checkedConvert(
            'latest',
            (v) => v == null
                ? null
                : ProviderCapacityLatest.fromJson(v as Map<String, dynamic>),
          ),
          alarm: $checkedConvert(
            'alarm',
            (v) => ProviderAlarm.fromJson(v as Map<String, dynamic>),
          ),
          refusals24h: $checkedConvert(
            'refusals_24h',
            (v) => (v as List<dynamic>)
                .map(
                  (e) => ProviderCapacityRefusals24hInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
          refusals7d: $checkedConvert('refusals_7d', (v) => (v as num).toInt()),
          startTimes7d: $checkedConvert(
            'start_times_7d',
            (v) => (v as List<dynamic>)
                .map(
                  (e) => ProviderCapacityStartTimes7dInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
          days: $checkedConvert(
            'days',
            (v) => (v as List<dynamic>)
                .map(
                  (e) => ProviderCapacityDaysInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'refusals24h': 'refusals_24h',
        'refusals7d': 'refusals_7d',
        'startTimes7d': 'start_times_7d',
      },
    );

Map<String, dynamic> _$ProviderCapacityToJson(ProviderCapacity instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'name': instance.name,
      'latest': instance.latest?.toJson(),
      'alarm': instance.alarm.toJson(),
      'refusals_24h': instance.refusals24h.map((e) => e.toJson()).toList(),
      'refusals_7d': instance.refusals7d,
      'start_times_7d': instance.startTimes7d.map((e) => e.toJson()).toList(),
      'days': instance.days.map((e) => e.toJson()).toList(),
    };
