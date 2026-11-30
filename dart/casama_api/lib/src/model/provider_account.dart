//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_account.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderAccount {
  /// Returns a new [ProviderAccount] instance.
  ProviderAccount({

    required  this.app,

    required  this.status,

     this.reconnectRecommended,

     this.id,

     this.providerAccountId,

     this.label,

     this.accountIdentifier,

     this.accountKey,

     this.isDefault,

     this.authMode,

     this.botIds,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'app',
    required: true,
    includeIfNull: false,
  )


  final String app;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final ProviderAccountStatusEnum status;



      /// True when this app can switch to Casama's own OAuth sign-in (lower call cost); reconnecting replaces the older managed sign-in.
  @JsonKey(
    
    name: r'reconnect_recommended',
    required: false,
    includeIfNull: false,
  )


  final bool? reconnectRecommended;



  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'provider_account_id',
    required: false,
    includeIfNull: false,
  )


  final String? providerAccountId;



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
    required: false,
    includeIfNull: false,
  )


  final String? accountKey;



  @JsonKey(
    
    name: r'is_default',
    required: false,
    includeIfNull: false,
  )


  final bool? isDefault;



  @JsonKey(
    
    name: r'auth_mode',
    required: false,
    includeIfNull: false,
  )


  final ProviderAccountAuthModeEnum? authMode;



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


  final String? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderAccount &&
      other.app == app &&
      other.status == status &&
      other.reconnectRecommended == reconnectRecommended &&
      other.id == id &&
      other.providerAccountId == providerAccountId &&
      other.label == label &&
      other.accountIdentifier == accountIdentifier &&
      other.accountKey == accountKey &&
      other.isDefault == isDefault &&
      other.authMode == authMode &&
      other.botIds == botIds &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        app.hashCode +
        status.hashCode +
        reconnectRecommended.hashCode +
        id.hashCode +
        providerAccountId.hashCode +
        (label == null ? 0 : label.hashCode) +
        (accountIdentifier == null ? 0 : accountIdentifier.hashCode) +
        accountKey.hashCode +
        isDefault.hashCode +
        authMode.hashCode +
        botIds.hashCode +
        createdAt.hashCode;

  factory ProviderAccount.fromJson(Map<String, dynamic> json) => _$ProviderAccountFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderAccountToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum ProviderAccountStatusEnum {
@JsonValue(r'connected')
connected(r'connected'),
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'error')
error(r'error');

const ProviderAccountStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



enum ProviderAccountAuthModeEnum {
@JsonValue(r'managed')
managed(r'managed'),
@JsonValue(r'custom')
custom(r'custom');

const ProviderAccountAuthModeEnum(this.value);

final String value;

@override
String toString() => value;
}


