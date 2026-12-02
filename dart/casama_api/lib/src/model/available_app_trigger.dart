//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/available_app_trigger_accounts_inner.dart';
import 'package:casama_api/src/model/available_app_trigger_config_fields_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'available_app_trigger.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailableAppTrigger {
  /// Returns a new [AvailableAppTrigger] instance.
  AvailableAppTrigger({

    required  this.integrationId,

    required  this.toolkit,

    required  this.appId,

    required  this.appName,

    required  this.slug,

    required  this.label,

    required  this.description,

    required  this.defaultUsesComputer,

     this.configFields,

     this.accounts,
  });

  @JsonKey(
    
    name: r'integration_id',
    required: true,
    includeIfNull: false,
  )


  final String integrationId;



  @JsonKey(
    
    name: r'toolkit',
    required: true,
    includeIfNull: false,
  )


  final String toolkit;



  @JsonKey(
    
    name: r'app_id',
    required: true,
    includeIfNull: true,
  )


  final String? appId;



  @JsonKey(
    
    name: r'app_name',
    required: true,
    includeIfNull: false,
  )


  final String appName;



  @JsonKey(
    
    name: r'slug',
    required: true,
    includeIfNull: false,
  )


  final String slug;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: false,
  )


  final String label;



  @JsonKey(
    
    name: r'description',
    required: true,
    includeIfNull: false,
  )


  final String description;



  @JsonKey(
    
    name: r'default_uses_computer',
    required: true,
    includeIfNull: false,
  )


  final bool defaultUsesComputer;



  @JsonKey(
    
    name: r'config_fields',
    required: false,
    includeIfNull: false,
  )


  final List<AvailableAppTriggerConfigFieldsInner>? configFields;



  @JsonKey(
    
    name: r'accounts',
    required: false,
    includeIfNull: false,
  )


  final List<AvailableAppTriggerAccountsInner>? accounts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailableAppTrigger &&
      other.integrationId == integrationId &&
      other.toolkit == toolkit &&
      other.appId == appId &&
      other.appName == appName &&
      other.slug == slug &&
      other.label == label &&
      other.description == description &&
      other.defaultUsesComputer == defaultUsesComputer &&
      other.configFields == configFields &&
      other.accounts == accounts;

    @override
    int get hashCode =>
        integrationId.hashCode +
        toolkit.hashCode +
        (appId == null ? 0 : appId.hashCode) +
        appName.hashCode +
        slug.hashCode +
        label.hashCode +
        description.hashCode +
        defaultUsesComputer.hashCode +
        configFields.hashCode +
        accounts.hashCode;

  factory AvailableAppTrigger.fromJson(Map<String, dynamic> json) => _$AvailableAppTriggerFromJson(json);

  Map<String, dynamic> toJson() => _$AvailableAppTriggerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

