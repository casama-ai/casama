//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/webhook_provider.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rotate_webhook_secret_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RotateWebhookSecretResponse {
  /// Returns a new [RotateWebhookSecretResponse] instance.
  RotateWebhookSecretResponse({

    required  this.webhookUrl,

    required  this.webhookSecret,

    required  this.provider,
  });

  @JsonKey(
    
    name: r'webhook_url',
    required: true,
    includeIfNull: false,
  )


  final String webhookUrl;



      /// Shown once; store securely
  @JsonKey(
    
    name: r'webhook_secret',
    required: true,
    includeIfNull: false,
  )


  final String webhookSecret;



  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final WebhookProvider provider;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RotateWebhookSecretResponse &&
      other.webhookUrl == webhookUrl &&
      other.webhookSecret == webhookSecret &&
      other.provider == provider;

    @override
    int get hashCode =>
        webhookUrl.hashCode +
        webhookSecret.hashCode +
        provider.hashCode;

  factory RotateWebhookSecretResponse.fromJson(Map<String, dynamic> json) => _$RotateWebhookSecretResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RotateWebhookSecretResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

