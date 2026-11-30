//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/integration_account.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'account_connect_status.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AccountConnectStatus {
  /// Returns a new [AccountConnectStatus] instance.
  AccountConnectStatus({

    required  this.status,

     this.account,

     this.existingAccount,

     this.message,

     this.error,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final AccountConnectStatusStatusEnum status;



  @JsonKey(
    
    name: r'account',
    required: false,
    includeIfNull: false,
  )


  final IntegrationAccount? account;



  @JsonKey(
    
    name: r'existing_account',
    required: false,
    includeIfNull: false,
  )


  final IntegrationAccount? existingAccount;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;



  @JsonKey(
    
    name: r'error',
    required: false,
    includeIfNull: false,
  )


  final String? error;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AccountConnectStatus &&
      other.status == status &&
      other.account == account &&
      other.existingAccount == existingAccount &&
      other.message == message &&
      other.error == error;

    @override
    int get hashCode =>
        status.hashCode +
        account.hashCode +
        existingAccount.hashCode +
        message.hashCode +
        error.hashCode;

  factory AccountConnectStatus.fromJson(Map<String, dynamic> json) => _$AccountConnectStatusFromJson(json);

  Map<String, dynamic> toJson() => _$AccountConnectStatusToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AccountConnectStatusStatusEnum {
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'connected')
connected(r'connected'),
@JsonValue(r'error')
error(r'error'),
@JsonValue(r'duplicate')
duplicate(r'duplicate');

const AccountConnectStatusStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


