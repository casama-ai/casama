// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_speed.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ModelSpeedCWProxy {
  ModelSpeed slowMs(int slowMs);

  ModelSpeed hour(ModelSpeedWindow hour);

  ModelSpeed day(ModelSpeedWindow day);

  ModelSpeed providers(List<ModelSpeedProvidersInner> providers);

  ModelSpeed byDay(List<ModelSpeedDay>? byDay);

  ModelSpeed ignored(List<ModelSpeedIgnoredInner> ignored);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeed(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeed(...).copyWith(id: 12, name: "My name")
  /// ```
  ModelSpeed call({
    int slowMs,
    ModelSpeedWindow hour,
    ModelSpeedWindow day,
    List<ModelSpeedProvidersInner> providers,
    List<ModelSpeedDay>? byDay,
    List<ModelSpeedIgnoredInner> ignored,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfModelSpeed.copyWith(...)` or call `instanceOfModelSpeed.copyWith.fieldName(value)` for a single field.
class _$ModelSpeedCWProxyImpl implements _$ModelSpeedCWProxy {
  const _$ModelSpeedCWProxyImpl(this._value);

  final ModelSpeed _value;

  @override
  ModelSpeed slowMs(int slowMs) => call(slowMs: slowMs);

  @override
  ModelSpeed hour(ModelSpeedWindow hour) => call(hour: hour);

  @override
  ModelSpeed day(ModelSpeedWindow day) => call(day: day);

  @override
  ModelSpeed providers(List<ModelSpeedProvidersInner> providers) =>
      call(providers: providers);

  @override
  ModelSpeed byDay(List<ModelSpeedDay>? byDay) => call(byDay: byDay);

  @override
  ModelSpeed ignored(List<ModelSpeedIgnoredInner> ignored) =>
      call(ignored: ignored);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeed(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeed(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ModelSpeed call({
    Object? slowMs = const $CopyWithPlaceholder(),
    Object? hour = const $CopyWithPlaceholder(),
    Object? day = const $CopyWithPlaceholder(),
    Object? providers = const $CopyWithPlaceholder(),
    Object? byDay = const $CopyWithPlaceholder(),
    Object? ignored = const $CopyWithPlaceholder(),
  }) {
    return ModelSpeed(
      slowMs: slowMs == const $CopyWithPlaceholder() || slowMs == null
          ? _value.slowMs
          // ignore: cast_nullable_to_non_nullable
          : slowMs as int,
      hour: hour == const $CopyWithPlaceholder() || hour == null
          ? _value.hour
          // ignore: cast_nullable_to_non_nullable
          : hour as ModelSpeedWindow,
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as ModelSpeedWindow,
      providers: providers == const $CopyWithPlaceholder() || providers == null
          ? _value.providers
          // ignore: cast_nullable_to_non_nullable
          : providers as List<ModelSpeedProvidersInner>,
      byDay: byDay == const $CopyWithPlaceholder()
          ? _value.byDay
          // ignore: cast_nullable_to_non_nullable
          : byDay as List<ModelSpeedDay>?,
      ignored: ignored == const $CopyWithPlaceholder() || ignored == null
          ? _value.ignored
          // ignore: cast_nullable_to_non_nullable
          : ignored as List<ModelSpeedIgnoredInner>,
    );
  }
}

extension $ModelSpeedCopyWith on ModelSpeed {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfModelSpeed.copyWith(...)` or `instanceOfModelSpeed.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ModelSpeedCWProxy get copyWith => _$ModelSpeedCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelSpeed _$ModelSpeedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'ModelSpeed',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['slow_ms', 'hour', 'day', 'providers', 'ignored'],
    );
    final val = ModelSpeed(
      slowMs: $checkedConvert('slow_ms', (v) => (v as num).toInt()),
      hour: $checkedConvert(
        'hour',
        (v) => ModelSpeedWindow.fromJson(v as Map<String, dynamic>),
      ),
      day: $checkedConvert(
        'day',
        (v) => ModelSpeedWindow.fromJson(v as Map<String, dynamic>),
      ),
      providers: $checkedConvert(
        'providers',
        (v) => (v as List<dynamic>)
            .map(
              (e) =>
                  ModelSpeedProvidersInner.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      byDay: $checkedConvert(
        'by_day',
        (v) => (v as List<dynamic>?)
            ?.map((e) => ModelSpeedDay.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      ignored: $checkedConvert(
        'ignored',
        (v) => (v as List<dynamic>)
            .map(
              (e) => ModelSpeedIgnoredInner.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'slowMs': 'slow_ms', 'byDay': 'by_day'},
);

Map<String, dynamic> _$ModelSpeedToJson(ModelSpeed instance) =>
    <String, dynamic>{
      'slow_ms': instance.slowMs,
      'hour': instance.hour.toJson(),
      'day': instance.day.toJson(),
      'providers': instance.providers.map((e) => e.toJson()).toList(),
      'by_day': ?instance.byDay?.map((e) => e.toJson()).toList(),
      'ignored': instance.ignored.map((e) => e.toJson()).toList(),
    };
