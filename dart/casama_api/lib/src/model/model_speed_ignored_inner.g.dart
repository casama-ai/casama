// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_speed_ignored_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ModelSpeedIgnoredInnerCWProxy {
  ModelSpeedIgnoredInner provider(String provider);

  ModelSpeedIgnoredInner since(String since);

  ModelSpeedIgnoredInner until(String until);

  ModelSpeedIgnoredInner p50TtftMs(int p50TtftMs);

  ModelSpeedIgnoredInner windowCalls(int windowCalls);

  ModelSpeedIgnoredInner strikes(int strikes);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedIgnoredInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedIgnoredInner(...).copyWith(id: 12, name: "My name")
  /// ```
  ModelSpeedIgnoredInner call({
    String provider,
    String since,
    String until,
    int p50TtftMs,
    int windowCalls,
    int strikes,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfModelSpeedIgnoredInner.copyWith(...)` or call `instanceOfModelSpeedIgnoredInner.copyWith.fieldName(value)` for a single field.
class _$ModelSpeedIgnoredInnerCWProxyImpl
    implements _$ModelSpeedIgnoredInnerCWProxy {
  const _$ModelSpeedIgnoredInnerCWProxyImpl(this._value);

  final ModelSpeedIgnoredInner _value;

  @override
  ModelSpeedIgnoredInner provider(String provider) => call(provider: provider);

  @override
  ModelSpeedIgnoredInner since(String since) => call(since: since);

  @override
  ModelSpeedIgnoredInner until(String until) => call(until: until);

  @override
  ModelSpeedIgnoredInner p50TtftMs(int p50TtftMs) => call(p50TtftMs: p50TtftMs);

  @override
  ModelSpeedIgnoredInner windowCalls(int windowCalls) =>
      call(windowCalls: windowCalls);

  @override
  ModelSpeedIgnoredInner strikes(int strikes) => call(strikes: strikes);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ModelSpeedIgnoredInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ModelSpeedIgnoredInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ModelSpeedIgnoredInner call({
    Object? provider = const $CopyWithPlaceholder(),
    Object? since = const $CopyWithPlaceholder(),
    Object? until = const $CopyWithPlaceholder(),
    Object? p50TtftMs = const $CopyWithPlaceholder(),
    Object? windowCalls = const $CopyWithPlaceholder(),
    Object? strikes = const $CopyWithPlaceholder(),
  }) {
    return ModelSpeedIgnoredInner(
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String,
      since: since == const $CopyWithPlaceholder() || since == null
          ? _value.since
          // ignore: cast_nullable_to_non_nullable
          : since as String,
      until: until == const $CopyWithPlaceholder() || until == null
          ? _value.until
          // ignore: cast_nullable_to_non_nullable
          : until as String,
      p50TtftMs: p50TtftMs == const $CopyWithPlaceholder() || p50TtftMs == null
          ? _value.p50TtftMs
          // ignore: cast_nullable_to_non_nullable
          : p50TtftMs as int,
      windowCalls:
          windowCalls == const $CopyWithPlaceholder() || windowCalls == null
          ? _value.windowCalls
          // ignore: cast_nullable_to_non_nullable
          : windowCalls as int,
      strikes: strikes == const $CopyWithPlaceholder() || strikes == null
          ? _value.strikes
          // ignore: cast_nullable_to_non_nullable
          : strikes as int,
    );
  }
}

extension $ModelSpeedIgnoredInnerCopyWith on ModelSpeedIgnoredInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfModelSpeedIgnoredInner.copyWith(...)` or `instanceOfModelSpeedIgnoredInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ModelSpeedIgnoredInnerCWProxy get copyWith =>
      _$ModelSpeedIgnoredInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModelSpeedIgnoredInner _$ModelSpeedIgnoredInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ModelSpeedIgnoredInner',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'provider',
        'since',
        'until',
        'p50_ttft_ms',
        'window_calls',
        'strikes',
      ],
    );
    final val = ModelSpeedIgnoredInner(
      provider: $checkedConvert('provider', (v) => v as String),
      since: $checkedConvert('since', (v) => v as String),
      until: $checkedConvert('until', (v) => v as String),
      p50TtftMs: $checkedConvert('p50_ttft_ms', (v) => (v as num).toInt()),
      windowCalls: $checkedConvert('window_calls', (v) => (v as num).toInt()),
      strikes: $checkedConvert('strikes', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'p50TtftMs': 'p50_ttft_ms',
    'windowCalls': 'window_calls',
  },
);

Map<String, dynamic> _$ModelSpeedIgnoredInnerToJson(
  ModelSpeedIgnoredInner instance,
) => <String, dynamic>{
  'provider': instance.provider,
  'since': instance.since,
  'until': instance.until,
  'p50_ttft_ms': instance.p50TtftMs,
  'window_calls': instance.windowCalls,
  'strikes': instance.strikes,
};
