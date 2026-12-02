// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_speed_window.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ModelSpeedWindowCWProxy {
  ModelSpeedWindow calls(int calls);

  ModelSpeedWindow ttftP50Ms(int? ttftP50Ms);

  ModelSpeedWindow ttftP90Ms(int? ttftP90Ms);

  ModelSpeedWindow modelP50Ms(int? modelP50Ms);

  ModelSpeedWindow modelP90Ms(int? modelP90Ms);

  ModelSpeedWindow cacheHitRate(num? cacheHitRate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedWindow(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedWindow(...).copyWith(id: 12, name: "My name")
  /// ```
  ModelSpeedWindow call({
    int calls,
    int? ttftP50Ms,
    int? ttftP90Ms,
    int? modelP50Ms,
    int? modelP90Ms,
    num? cacheHitRate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfModelSpeedWindow.copyWith(...)` or call `instanceOfModelSpeedWindow.copyWith.fieldName(value)` for a single field.
class _$ModelSpeedWindowCWProxyImpl implements _$ModelSpeedWindowCWProxy {
  const _$ModelSpeedWindowCWProxyImpl(this._value);

  final ModelSpeedWindow _value;

  @override
  ModelSpeedWindow calls(int calls) => call(calls: calls);

  @override
  ModelSpeedWindow ttftP50Ms(int? ttftP50Ms) => call(ttftP50Ms: ttftP50Ms);

  @override
  ModelSpeedWindow ttftP90Ms(int? ttftP90Ms) => call(ttftP90Ms: ttftP90Ms);

  @override
  ModelSpeedWindow modelP50Ms(int? modelP50Ms) => call(modelP50Ms: modelP50Ms);

  @override
  ModelSpeedWindow modelP90Ms(int? modelP90Ms) => call(modelP90Ms: modelP90Ms);

  @override
  ModelSpeedWindow cacheHitRate(num? cacheHitRate) =>
      call(cacheHitRate: cacheHitRate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedWindow(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedWindow(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ModelSpeedWindow call({
    Object? calls = const $CopyWithPlaceholder(),
    Object? ttftP50Ms = const $CopyWithPlaceholder(),
    Object? ttftP90Ms = const $CopyWithPlaceholder(),
    Object? modelP50Ms = const $CopyWithPlaceholder(),
    Object? modelP90Ms = const $CopyWithPlaceholder(),
    Object? cacheHitRate = const $CopyWithPlaceholder(),
  }) {
    return ModelSpeedWindow(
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

extension $ModelSpeedWindowCopyWith on ModelSpeedWindow {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfModelSpeedWindow.copyWith(...)` or `instanceOfModelSpeedWindow.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ModelSpeedWindowCWProxy get copyWith => _$ModelSpeedWindowCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelSpeedWindow _$ModelSpeedWindowFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ModelSpeedWindow',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'calls',
        'ttft_p50_ms',
        'ttft_p90_ms',
        'model_p50_ms',
        'model_p90_ms',
        'cache_hit_rate',
      ],
    );
    final val = ModelSpeedWindow(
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

Map<String, dynamic> _$ModelSpeedWindowToJson(ModelSpeedWindow instance) =>
    <String, dynamic>{
      'calls': instance.calls,
      'ttft_p50_ms': instance.ttftP50Ms,
      'ttft_p90_ms': instance.ttftP90Ms,
      'model_p50_ms': instance.modelP50Ms,
      'model_p90_ms': instance.modelP90Ms,
      'cache_hit_rate': instance.cacheHitRate,
    };
