//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'integration_account.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class IntegrationAccount {
  /// Returns a new [IntegrationAccount] instance.
  IntegrationAccount({

    required  this.id,

    required  this.integrationId,

    required  this.providerAccountId,

    required  this.toolkit,

     this.appId,

     this.label,

     this.accountIdentifier,

    required  this.accountKey,

    required  this.status,

    required  this.isDefault,

     this.authMode,

     this.reconnectRecommended,

     this.botIds,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'integration_id',
    required: true,
    includeIfNull: false,
  )


  final String integrationId;



  @JsonKey(
    
    name: r'provider_account_id',
    required: true,
    includeIfNull: false,
  )


  final String providerAccountId;



  @JsonKey(
    
    name: r'toolkit',
    required: true,
    includeIfNull: false,
  )


  final String toolkit;



  @JsonKey(
    
    name: r'app_id',
    required: false,
    includeIfNull: false,
  )


  final String? appId;



  @JsonKey(
    
    name: r'label',
    required: false,
    includeIfNull: false,
  )


  final String? label;



  @JsonKey(
    
    name: r'account_identifier',
    required: false,
    includeIfNull: false,
  )


  final String? accountIdentifier;



  @JsonKey(
    
    name: r'account_key',
    required: true,
    includeIfNull: false,
  )


  final String accountKey;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final IntegrationAccountStatusEnum status;



  @JsonKey(
    
    name: r'is_default',
    required: true,
    includeIfNull: false,
  )


  final bool isDefault;



  @JsonKey(
    
    name: r'auth_mode',
    required: false,
    includeIfNull: false,
  )


  final IntegrationAccountAuthModeEnum? authMode;



  @JsonKey(
    
    name: r'reconnect_recommended',
    required: false,
    includeIfNull: false,
  )


  final bool? reconnectRecommended;



  @JsonKey(
    
    name: r'bot_ids',
    required: false,
    includeIfNull: false,
  )


  final List<String>? botIds;



  @JsonKey(
    
    name: r'created_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is IntegrationAccount &&
      other.id == id &&
      other.integrationId == integrationId &&
      other.providerAccountId == providerAccountId &&
      other.toolkit == toolkit &&
      other.appId == appId &&
      other.label == label &&
      other.accountIdentifier == accountIdentifier &&
      other.accountKey == accountKey &&
      other.status == status &&
      other.isDefault == isDefault &&
      other.authMode == authMode &&
      other.reconnectRecommended == reconnectRecommended &&
      other.botIds == botIds &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        integrationId.hashCode +
        providerAccountId.hashCode +
        toolkit.hashCode +
        (appId == null ? 0 : appId.hashCode) +
        (label == null ? 0 : label.hashCode) +
        (accountIdentifier == null ? 0 : accountIdentifier.hashCode) +
        accountKey.hashCode +
        status.hashCode +
        isDefault.hashCode +
        authMode.hashCode +
        reconnectRecommended.hashCode +
        botIds.hashCode +
        createdAt.hashCode;

  factory IntegrationAccount.fromJson(Map<String, dynamic> json) => _$IntegrationAccountFromJson(json);

  Map<String, dynamic> toJson() => _$IntegrationAccountToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum IntegrationAccountStatusEnum {
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'connected')
connected(r'connected'),
@JsonValue(r'error')
error(r'error');

const IntegrationAccountStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



enum IntegrationAccountAuthModeEnum {
@JsonValue(r'managed')
managed(r'managed'),
@JsonValue(r'custom')
custom(r'custom');

const IntegrationAccountAuthModeEnum(this.value);

final String value;

@override
String toString() => value;
}


