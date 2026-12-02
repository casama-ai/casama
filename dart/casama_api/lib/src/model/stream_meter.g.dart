// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stream_meter.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$StreamMeterCWProxy {
  StreamMeter runningSince(DateTime runningSince);

  StreamMeter usdPerHour(num usdPerHour);

  StreamMeter todayUsd(num todayUsd);

  StreamMeter byo(bool byo);

  StreamMeter provider(String provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `StreamMeter(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// StreamMeter(...).copyWith(id: 12, name: "My name")
  /// ```
  StreamMeter call({
    DateTime runningSince,
    num usdPerHour,
    num todayUsd,
    bool byo,
    String provider,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfStreamMeter.copyWith(...)` or call `instanceOfStreamMeter.copyWith.fieldName(value)` for a single field.
class _$StreamMeterCWProxyImpl implements _$StreamMeterCWProxy {
  const _$StreamMeterCWProxyImpl(this._value);

  final StreamMeter _value;

  @override
  StreamMeter runningSince(DateTime runningSince) =>
      call(runningSince: runningSince);

  @override
  StreamMeter usdPerHour(num usdPerHour) => call(usdPerHour: usdPerHour);

  @override
  StreamMeter todayUsd(num todayUsd) => call(todayUsd: todayUsd);

  @override
  StreamMeter byo(bool byo) => call(byo: byo);

  @override
  StreamMeter provider(String provider) => call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `StreamMeter(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// StreamMeter(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  StreamMeter call({
    Object? runningSince = const $CopyWithPlaceholder(),
    Object? usdPerHour = const $CopyWithPlaceholder(),
    Object? todayUsd = const $CopyWithPlaceholder(),
    Object? byo = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return StreamMeter(
      runningSince:
          runningSince == const $CopyWithPlaceholder() || runningSince == null
          ? _value.runningSince
          // ignore: cast_nullable_to_non_nullable
          : runningSince as DateTime,
      usdPerHour:
          usdPerHour == const $CopyWithPlaceholder() || usdPerHour == null
          ? _value.usdPerHour
          // ignore: cast_nullable_to_non_nullable
          : usdPerHour as num,
      todayUsd: todayUsd == const $CopyWithPlaceholder() || todayUsd == null
          ? _value.todayUsd
          // ignore: cast_nullable_to_non_nullable
          : todayUsd as num,
      byo: byo == const $CopyWithPlaceholder() || byo == null
          ? _value.byo
          // ignore: cast_nullable_to_non_nullable
          : byo as bool,
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String,
    );
  }
}

extension $StreamMeterCopyWith on StreamMeter {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfStreamMeter.copyWith(...)` or `instanceOfStreamMeter.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$StreamMeterCWProxy get copyWith => _$StreamMeterCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StreamMeter _$StreamMeterFromJson(Map<String, dynamic> json) => $checkedCreate(
  'StreamMeter',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'running_since',
        'usd_per_hour',
        'today_usd',
        'byo',
        'provider',
      ],
    );
    final val = StreamMeter(
      runningSince: $checkedConvert(
        'running_since',
        (v) => DateTime.parse(v as String),
      ),
      usdPerHour: $checkedConvert('usd_per_hour', (v) => v as num),
      todayUsd: $checkedConvert('today_usd', (v) => v as num),
      byo: $checkedConvert('byo', (v) => v as bool),
      provider: $checkedConvert('provider', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'runningSince': 'running_since',
    'usdPerHour': 'usd_per_hour',
    'todayUsd': 'today_usd',
  },
);

Map<String, dynamic> _$StreamMeterToJson(StreamMeter instance) =>
    <String, dynamic>{
      'running_since': instance.runningSince.toIso8601String(),
      'usd_per_hour': instance.usdPerHour,
      'today_usd': instance.todayUsd,
      'byo': instance.byo,
      'provider': instance.provider,
    };
