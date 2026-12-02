// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rotate_webhook_secret_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RotateWebhookSecretResponseCWProxy {
  RotateWebhookSecretResponse webhookUrl(String webhookUrl);

  RotateWebhookSecretResponse webhookSecret(String webhookSecret);

  RotateWebhookSecretResponse provider(WebhookProvider provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `RotateWebhookSecretResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// RotateWebhookSecretResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  RotateWebhookSecretResponse call({
    String webhookUrl,
    String webhookSecret,
    WebhookProvider provider,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfRotateWebhookSecretResponse.copyWith(...)` or call `instanceOfRotateWebhookSecretResponse.copyWith.fieldName(value)` for a single field.
class _$RotateWebhookSecretResponseCWProxyImpl
    implements _$RotateWebhookSecretResponseCWProxy {
  const _$RotateWebhookSecretResponseCWProxyImpl(this._value);

  final RotateWebhookSecretResponse _value;

  @override
  RotateWebhookSecretResponse webhookUrl(String webhookUrl) =>
      call(webhookUrl: webhookUrl);

  @override
  RotateWebhookSecretResponse webhookSecret(String webhookSecret) =>
      call(webhookSecret: webhookSecret);

  @override
  RotateWebhookSecretResponse provider(WebhookProvider provider) =>
      call(provider: provider);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `RotateWebhookSecretResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// RotateWebhookSecretResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  RotateWebhookSecretResponse call({
    Object? webhookUrl = const $CopyWithPlaceholder(),
    Object? webhookSecret = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
  }) {
    return RotateWebhookSecretResponse(
      webhookUrl:
          webhookUrl == const $CopyWithPlaceholder() || webhookUrl == null
          ? _value.webhookUrl
          // ignore: cast_nullable_to_non_nullable
          : webhookUrl as String,
      webhookSecret:
          webhookSecret == const $CopyWithPlaceholder() || webhookSecret == null
          ? _value.webhookSecret
          // ignore: cast_nullable_to_non_nullable
          : webhookSecret as String,
      provider: provider == const $CopyWithPlaceholder() || provider == null
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as WebhookProvider,
    );
  }
}

extension $RotateWebhookSecretResponseCopyWith on RotateWebhookSecretResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfRotateWebhookSecretResponse.copyWith(...)` or `instanceOfRotateWebhookSecretResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RotateWebhookSecretResponseCWProxy get copyWith =>
      _$RotateWebhookSecretResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RotateWebhookSecretResponse _$RotateWebhookSecretResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'RotateWebhookSecretResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['webhook_url', 'webhook_secret', 'provider'],
    );
    final val = RotateWebhookSecretResponse(
      webhookUrl: $checkedConvert('webhook_url', (v) => v as String),
      webhookSecret: $checkedConvert('webhook_secret', (v) => v as String),
      provider: $checkedConvert(
        'provider',
        (v) => $enumDecode(_$WebhookProviderEnumMap, v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'webhookUrl': 'webhook_url',
    'webhookSecret': 'webhook_secret',
  },
);

Map<String, dynamic> _$RotateWebhookSecretResponseToJson(
  RotateWebhookSecretResponse instance,
) => <String, dynamic>{
  'webhook_url': instance.webhookUrl,
  'webhook_secret': instance.webhookSecret,
  'provider': _$WebhookProviderEnumMap[instance.provider]!,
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
