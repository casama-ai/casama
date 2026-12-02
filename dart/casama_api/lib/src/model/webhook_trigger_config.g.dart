// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_trigger_config.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WebhookTriggerConfigCWProxy {
  WebhookTriggerConfig provider(WebhookProvider? provider);

  WebhookTriggerConfig events(List<String>? events);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WebhookTriggerConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WebhookTriggerConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  WebhookTriggerConfig call({WebhookProvider? provider, List<String>? events});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWebhookTriggerConfig.copyWith(...)` or call `instanceOfWebhookTriggerConfig.copyWith.fieldName(value)` for a single field.
class _$WebhookTriggerConfigCWProxyImpl
    implements _$WebhookTriggerConfigCWProxy {
  const _$WebhookTriggerConfigCWProxyImpl(this._value);

  final WebhookTriggerConfig _value;

  @override
  WebhookTriggerConfig provider(WebhookProvider? provider) =>
      call(provider: provider);

  @override
  WebhookTriggerConfig events(List<String>? events) => call(events: events);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WebhookTriggerConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WebhookTriggerConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WebhookTriggerConfig call({
    Object? provider = const $CopyWithPlaceholder(),
    Object? events = const $CopyWithPlaceholder(),
  }) {
    return WebhookTriggerConfig(
      provider: provider == const $CopyWithPlaceholder()
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as WebhookProvider?,
      events: events == const $CopyWithPlaceholder()
          ? _value.events
          // ignore: cast_nullable_to_non_nullable
          : events as List<String>?,
    );
  }
}

extension $WebhookTriggerConfigCopyWith on WebhookTriggerConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWebhookTriggerConfig.copyWith(...)` or `instanceOfWebhookTriggerConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WebhookTriggerConfigCWProxy get copyWith =>
      _$WebhookTriggerConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WebhookTriggerConfig _$WebhookTriggerConfigFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WebhookTriggerConfig', json, ($checkedConvert) {
  final val = WebhookTriggerConfig(
    provider: $checkedConvert(
      'provider',
      (v) => $enumDecodeNullable(_$WebhookProviderEnumMap, v),
    ),
    events: $checkedConvert(
      'events',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$WebhookTriggerConfigToJson(
  WebhookTriggerConfig instance,
) => <String, dynamic>{
  'provider': ?_$WebhookProviderEnumMap[instance.provider],
  'events': ?instance.events,
};

const _$WebhookProviderEnumMap = {
  WebhookProvider.standard: 'standard',
  WebhookProvider.github: 'github',
  WebhookProvider.linear: 'linear',
  WebhookProvider.sentry: 'sentry',
  WebhookProvider.stripe: 'stripe',
  WebhookProvider.custom: 'custom',
  WebhookProvider.bearer: 'bearer',
};
