//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'app_event_trigger_config.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AppEventTriggerConfig {
  /// Returns a new [AppEventTriggerConfig] instance.
  AppEventTriggerConfig({

    required  this.integrationId,

     this.accountId,

    required  this.toolkit,

    required  this.triggerSlug,

     this.triggerConfig,
  });

      /// Connected Composio integration id
  @JsonKey(
    
    name: r'integration_id',
    required: true,
    includeIfNull: false,
  )


  final String integrationId;



      /// Optional integration_accounts.id when multiple accounts are connected
  @JsonKey(
    
    name: r'account_id',
    required: false,
    includeIfNull: false,
  )


  final String? accountId;



      /// Composio toolkit slug (e.g. github, slack, gmail)
  @JsonKey(
    
    name: r'toolkit',
    required: true,
    includeIfNull: false,
  )


  final String toolkit;



      /// Composio trigger slug (e.g. GITHUB_PULL_REQUEST_EVENT)
  @JsonKey(
    
    name: r'trigger_slug',
    required: true,
    includeIfNull: false,
  )


  final String triggerSlug;



  @JsonKey(
    
    name: r'trigger_config',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object?>? triggerConfig;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AppEventTriggerConfig &&
      other.integrationId == integrationId &&
      other.accountId == accountId &&
      other.toolkit == toolkit &&
      other.triggerSlug == triggerSlug &&
      other.triggerConfig == triggerConfig;

    @override
    int get hashCode =>
        integrationId.hashCode +
        (accountId == null ? 0 : accountId.hashCode) +
        toolkit.hashCode +
        triggerSlug.hashCode +
        triggerConfig.hashCode;

  factory AppEventTriggerConfig.fromJson(Map<String, dynamic> json) => _$AppEventTriggerConfigFromJson(json);

  Map<String, dynamic> toJson() => _$AppEventTriggerConfigToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

