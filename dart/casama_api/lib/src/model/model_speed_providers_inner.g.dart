// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_speed_providers_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ModelSpeedProvidersInnerCWProxy {
  ModelSpeedProvidersInner provider(String provider);

  ModelSpeedProvidersInner slug(String slug);

  ModelSpeedProvidersInner calls1h(int calls1h);

  ModelSpeedProvidersInner ttftP501hMs(int? ttftP501hMs);

  ModelSpeedProvidersInner calls1d(int calls1d);

  ModelSpeedProvidersInner ttftP501dMs(int? ttftP501dMs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedProvidersInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedProvidersInner(...).copyWith(id: 12, name: "My name")
  /// ```
  ModelSpeedProvidersInner call({
    String provider,
    String slug,
    int calls1h,
    int? ttftP501hMs,
    int calls1d,
    int? ttftP501dMs,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfModelSpeedProvidersInner.copyWith(...)` or call `instanceOfModelSpeedProvidersInner.copyWith.fieldName(value)` for a single field.
class _$ModelSpeedProvidersInnerCWProxyImpl
    implements _$ModelSpeedProvidersInnerCWProxy {
  const _$ModelSpeedProvidersInnerCWProxyImpl(this._value);

  final ModelSpeedProvidersInner _value;

  @override
  ModelSpeedProvidersInner provider(String provider) =>
      call(provider: provider);

  @override
  ModelSpeedProvidersInner slug(String slug) => call(slug: slug);

  @override
  ModelSpeedProvidersInner calls1h(int calls1h) => call(calls1h: calls1h);

  @override
  ModelSpeedProvidersInner ttftP501hMs(int? ttftP501hMs) =>
      call(ttftP501hMs: ttftP501hMs);

  @override
  ModelSpeedProvidersInner calls1d(int calls1d) => call(calls1d: calls1d);

  @override
  ModelSpeedProvidersInner ttftP501dMs(int? ttftP501dMs) =>
      call(ttftP501dMs: ttftP501dMs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedProvidersInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedProvidersInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ModelSpeedProvidersInner call({
    Object? provider = const $CopyWithPlaceholder(),
    Object? slug = const $CopyWithPlaceholder(),
    Object? calls1h = const $CopyWithPlaceholder(),
    Object? ttftP501hMs = const $CopyWithPlaceholder(),
    Object? calls1d = const $CopyWithPlaceholder(),
    Object? ttftP501dMs = const $CopyWithPlaceholder(),
  }) {
    return ModelSpeedProvidersInner(
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String,
      slug: slug == const $CopyWithPlaceholder() || slug == null
          ? _value.slug
          // ignore: cast_nullable_to_non_nullable
          : slug as String,
      calls1h: calls1h == const $CopyWithPlaceholder() || calls1h == null
          ? _value.calls1h
          // ignore: cast_nullable_to_non_nullable
          : calls1h as int,
      ttftP501hMs: ttftP501hMs == const $CopyWithPlaceholder()
          ? _value.ttftP501hMs
          // ignore: cast_nullable_to_non_nullable
          : ttftP501hMs as int?,
      calls1d: calls1d == const $CopyWithPlaceholder() || calls1d == null
          ? _value.calls1d
          // ignore: cast_nullable_to_non_nullable
          : calls1d as int,
      ttftP501dMs: ttftP501dMs == const $CopyWithPlaceholder()
          ? _value.ttftP501dMs
          // ignore: cast_nullable_to_non_nullable
          : ttftP501dMs as int?,
    );
  }
}

extension $ModelSpeedProvidersInnerCopyWith on ModelSpeedProvidersInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfModelSpeedProvidersInner.copyWith(...)` or `instanceOfModelSpeedProvidersInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ModelSpeedProvidersInnerCWProxy get copyWith =>
      _$ModelSpeedProvidersInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelSpeedProvidersInner _$ModelSpeedProvidersInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ModelSpeedProvidersInner',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'provider',
        'slug',
        'calls_1h',
        'ttft_p50_1h_ms',
        'calls_1d',
        'ttft_p50_1d_ms',
      ],
    );
    final val = ModelSpeedProvidersInner(
      provider: $checkedConvert('provider', (v) => v as String),
      slug: $checkedConvert('slug', (v) => v as String),
      calls1h: $checkedConvert('calls_1h', (v) => (v as num).toInt()),
      ttftP501hMs: $checkedConvert(
        'ttft_p50_1h_ms',
        (v) => (v as num?)?.toInt(),
      ),
      calls1d: $checkedConvert('calls_1d', (v) => (v as num).toInt()),
      ttftP501dMs: $checkedConvert(
        'ttft_p50_1d_ms',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'calls1h': 'calls_1h',
    'ttftP501hMs': 'ttft_p50_1h_ms',
    'calls1d': 'calls_1d',
    'ttftP501dMs': 'ttft_p50_1d_ms',
  },
);

Map<String, dynamic> _$ModelSpeedProvidersInnerToJson(
  ModelSpeedProvidersInner instance,
) => <String, dynamic>{
  'provider': instance.provider,
  'slug': instance.slug,
  'calls_1h': instance.calls1h,
  'ttft_p50_1h_ms': instance.ttftP501hMs,
  'calls_1d': instance.calls1d,
  'ttft_p50_1d_ms': instance.ttftP501dMs,
};
