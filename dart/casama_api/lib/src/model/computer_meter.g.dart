// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'computer_meter.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ComputerMeterCWProxy {
  ComputerMeter runningSince(DateTime runningSince);

  ComputerMeter usdPerHour(num usdPerHour);

  ComputerMeter todayUsd(num todayUsd);

  ComputerMeter byo(bool byo);

  ComputerMeter provider(String provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ComputerMeter(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ComputerMeter(...).copyWith(id: 12, name: "My name")
  /// ```
  ComputerMeter call({
    DateTime runningSince,
    num usdPerHour,
    num todayUsd,
    bool byo,
    String provider,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfComputerMeter.copyWith(...)` or call `instanceOfComputerMeter.copyWith.fieldName(value)` for a single field.
class _$ComputerMeterCWProxyImpl implements _$ComputerMeterCWProxy {
  const _$ComputerMeterCWProxyImpl(this._value);

  final ComputerMeter _value;

  @override
  ComputerMeter runningSince(DateTime runningSince) =>
      call(runningSince: runningSince);

  @override
  ComputerMeter usdPerHour(num usdPerHour) => call(usdPerHour: usdPerHour);

  @override
  ComputerMeter todayUsd(num todayUsd) => call(todayUsd: todayUsd);

  @override
  ComputerMeter byo(bool byo) => call(byo: byo);

  @override
  ComputerMeter provider(String provider) => call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ComputerMeter(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ComputerMeter(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ComputerMeter call({
    Object? runningSince = const $CopyWithPlaceholder(),
    Object? usdPerHour = const $CopyWithPlaceholder(),
    Object? todayUsd = const $CopyWithPlaceholder(),
    Object? byo = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return ComputerMeter(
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

extension $ComputerMeterCopyWith on ComputerMeter {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfComputerMeter.copyWith(...)` or `instanceOfComputerMeter.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ComputerMeterCWProxy get copyWith => _$ComputerMeterCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComputerMeter _$ComputerMeterFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ComputerMeter',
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
        final val = ComputerMeter(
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

Map<String, dynamic> _$ComputerMeterToJson(ComputerMeter instance) =>
    <String, dynamic>{
      'running_since': instance.runningSince.toIso8601String(),
      'usd_per_hour': instance.usdPerHour,
      'today_usd': instance.todayUsd,
      'byo': instance.byo,
      'provider': instance.provider,
    };
