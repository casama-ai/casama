// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_speed_day.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ModelSpeedDayCWProxy {
  ModelSpeedDay day(String day);

  ModelSpeedDay calls(int calls);

  ModelSpeedDay ttftP50Ms(int? ttftP50Ms);

  ModelSpeedDay ttftP90Ms(int? ttftP90Ms);

  ModelSpeedDay modelP50Ms(int? modelP50Ms);

  ModelSpeedDay modelP90Ms(int? modelP90Ms);

  ModelSpeedDay cacheHitRate(num? cacheHitRate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedDay(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedDay(...).copyWith(id: 12, name: "My name")
  /// ```
  ModelSpeedDay call({
    String day,
    int calls,
    int? ttftP50Ms,
    int? ttftP90Ms,
    int? modelP50Ms,
    int? modelP90Ms,
    num? cacheHitRate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfModelSpeedDay.copyWith(...)` or call `instanceOfModelSpeedDay.copyWith.fieldName(value)` for a single field.
class _$ModelSpeedDayCWProxyImpl implements _$ModelSpeedDayCWProxy {
  const _$ModelSpeedDayCWProxyImpl(this._value);

  final ModelSpeedDay _value;

  @override
  ModelSpeedDay day(String day) => call(day: day);

  @override
  ModelSpeedDay calls(int calls) => call(calls: calls);

  @override
  ModelSpeedDay ttftP50Ms(int? ttftP50Ms) => call(ttftP50Ms: ttftP50Ms);

  @override
  ModelSpeedDay ttftP90Ms(int? ttftP90Ms) => call(ttftP90Ms: ttftP90Ms);

  @override
  ModelSpeedDay modelP50Ms(int? modelP50Ms) => call(modelP50Ms: modelP50Ms);

  @override
  ModelSpeedDay modelP90Ms(int? modelP90Ms) => call(modelP90Ms: modelP90Ms);

  @override
  ModelSpeedDay cacheHitRate(num? cacheHitRate) =>
      call(cacheHitRate: cacheHitRate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedDay(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedDay(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ModelSpeedDay call({
    Object? day = const $CopyWithPlaceholder(),
    Object? calls = const $CopyWithPlaceholder(),
    Object? ttftP50Ms = const $CopyWithPlaceholder(),
    Object? ttftP90Ms = const $CopyWithPlaceholder(),
    Object? modelP50Ms = const $CopyWithPlaceholder(),
    Object? modelP90Ms = const $CopyWithPlaceholder(),
    Object? cacheHitRate = const $CopyWithPlaceholder(),
  }) {
    return ModelSpeedDay(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      calls: calls == const $CopyWithPlaceholder() || calls == null
          ? _value.calls
          // ignore: cast_nullable_to_non_nullable
          : calls as int,
      ttftP50Ms: ttftP50Ms == const $CopyWithPlaceholder()
          ? _value.ttftP50Ms
          // ignore: cast_nullable_to_non_nullable
          : ttftP50Ms as int?,
      ttftP90Ms: ttftP90Ms == const $CopyWithPlaceholder()
          ? _value.ttftP90Ms
          // ignore: cast_nullable_to_non_nullable
          : ttftP90Ms as int?,
      modelP50Ms: modelP50Ms == const $CopyWithPlaceholder()
          ? _value.modelP50Ms
          // ignore: cast_nullable_to_non_nullable
          : modelP50Ms as int?,
      modelP90Ms: modelP90Ms == const $CopyWithPlaceholder()
          ? _value.modelP90Ms
          // ignore: cast_nullable_to_non_nullable
          : modelP90Ms as int?,
      cacheHitRate: cacheHitRate == const $CopyWithPlaceholder()
          ? _value.cacheHitRate
          // ignore: cast_nullable_to_non_nullable
          : cacheHitRate as num?,
    );
  }
}

extension $ModelSpeedDayCopyWith on ModelSpeedDay {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfModelSpeedDay.copyWith(...)` or `instanceOfModelSpeedDay.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ModelSpeedDayCWProxy get copyWith => _$ModelSpeedDayCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelSpeedDay _$ModelSpeedDayFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ModelSpeedDay',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'day',
        'calls',
        'ttft_p50_ms',
        'ttft_p90_ms',
        'model_p50_ms',
        'model_p90_ms',
        'cache_hit_rate',
      ],
    );
    final val = ModelSpeedDay(
      day: $checkedConvert('day', (v) => v as String),
      calls: $checkedConvert('calls', (v) => (v as num).toInt()),
      ttftP50Ms: $checkedConvert('ttft_p50_ms', (v) => (v as num?)?.toInt()),
      ttftP90Ms: $checkedConvert('ttft_p90_ms', (v) => (v as num?)?.toInt()),
      modelP50Ms: $checkedConvert('model_p50_ms', (v) => (v as num?)?.toInt()),
      modelP90Ms: $checkedConvert('model_p90_ms', (v) => (v as num?)?.toInt()),
      cacheHitRate: $checkedConvert('cache_hit_rate', (v) => v as num?),
    );
    return val;
  },
  fieldKeyMap: const {
    'ttftP50Ms': 'ttft_p50_ms',
    'ttftP90Ms': 'ttft_p90_ms',
    'modelP50Ms': 'model_p50_ms',
    'modelP90Ms': 'model_p90_ms',
    'cacheHitRate': 'cache_hit_rate',
  },
);

Map<String, dynamic> _$ModelSpeedDayToJson(ModelSpeedDay instance) =>
    <String, dynamic>{
      'day': instance.day,
      'calls': instance.calls,
      'ttft_p50_ms': instance.ttftP50Ms,
      'ttft_p90_ms': instance.ttftP90Ms,
      'model_p50_ms': instance.modelP50Ms,
      'model_p90_ms': instance.modelP90Ms,
      'cache_hit_rate': instance.cacheHitRate,
    };
