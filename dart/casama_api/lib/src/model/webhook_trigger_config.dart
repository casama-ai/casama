//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/webhook_provider.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'webhook_trigger_config.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WebhookTriggerConfig {
  /// Returns a new [WebhookTriggerConfig] instance.
  WebhookTriggerConfig({

     this.provider,

     this.events,
  });

  @JsonKey(
    
    name: r'provider',
    required: false,
    includeIfNull: false,
  )


  final WebhookProvider? provider;



  @JsonKey(
    
    name: r'events',
    required: false,
    includeIfNull: false,
  )


  final List<String>? events;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WebhookTriggerConfig &&
      other.provider == provider &&
      other.events == events;

    @override
    int get hashCode =>
        provider.hashCode +
        events.hashCode;

  factory WebhookTriggerConfig.fromJson(Map<String, dynamic> json) => _$WebhookTriggerConfigFromJson(json);

  Map<String, dynamic> toJson() => _$WebhookTriggerConfigToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

