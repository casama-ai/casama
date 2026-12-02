//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
enum WebhookProvider {
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'standard')
      standard(r'standard'),
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'github')
      github(r'github'),
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'linear')
      linear(r'linear'),
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'sentry')
      sentry(r'sentry'),
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'stripe')
      stripe(r'stripe'),
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'custom')
      custom(r'custom'),
          /// Signing/auth scheme for webhook routines: standard (Standard Webhooks), github, linear, sentry, stripe, custom (X-Casama-Signature), or bearer
      @JsonValue(r'bearer')
      bearer(r'bearer');

  const WebhookProvider(this.value);

  final String value;

  @override
  String toString() => value;
}
