//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_admin_abuse_settings_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UpdateAdminAbuseSettingsRequest {
  /// Returns a new [UpdateAdminAbuseSettingsRequest] instance.
  UpdateAdminAbuseSettingsRequest({

     this.disposableSignup,

     this.inboxDedupe,

     this.oauthSubDedupe,

     this.customDomainMode,

     this.customDomainFreeCap,

     this.aliasDomainMode,

     this.deviceDedupeMode,

     this.deviceFreeCap,

     this.ipVelocityMode,

     this.ip24hFreeCap,

     this.subnet24hFreeCap,

     this.referralGuardMode,

     this.clusterAutoHoldMode,

     this.clusterAutoHoldMinAccounts,
  });

  @JsonKey(
    
    name: r'disposable_signup',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestDisposableSignupEnum? disposableSignup;



  @JsonKey(
    
    name: r'inbox_dedupe',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestInboxDedupeEnum? inboxDedupe;



  @JsonKey(
    
    name: r'oauth_sub_dedupe',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestOauthSubDedupeEnum? oauthSubDedupe;



  @JsonKey(
    
    name: r'custom_domain_mode',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestCustomDomainModeEnum? customDomainMode;



          // minimum: 0
          // maximum: 100
  @JsonKey(
    
    name: r'custom_domain_free_cap',
    required: false,
    includeIfNull: false,
  )


  final int? customDomainFreeCap;



  @JsonKey(
    
    name: r'alias_domain_mode',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestAliasDomainModeEnum? aliasDomainMode;



  @JsonKey(
    
    name: r'device_dedupe_mode',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestDeviceDedupeModeEnum? deviceDedupeMode;



          // minimum: 1
          // maximum: 20
  @JsonKey(
    
    name: r'device_free_cap',
    required: false,
    includeIfNull: false,
  )


  final int? deviceFreeCap;



  @JsonKey(
    
    name: r'ip_velocity_mode',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestIpVelocityModeEnum? ipVelocityMode;



          // minimum: 1
          // maximum: 100
  @JsonKey(
    
    name: r'ip_24h_free_cap',
    required: false,
    includeIfNull: false,
  )


  final int? ip24hFreeCap;



          // minimum: 1
          // maximum: 200
  @JsonKey(
    
    name: r'subnet_24h_free_cap',
    required: false,
    includeIfNull: false,
  )


  final int? subnet24hFreeCap;



  @JsonKey(
    
    name: r'referral_guard_mode',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestReferralGuardModeEnum? referralGuardMode;



  @JsonKey(
    
    name: r'cluster_auto_hold_mode',
    required: false,
    includeIfNull: false,
  )


  final UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum? clusterAutoHoldMode;



          // minimum: 2
          // maximum: 20
  @JsonKey(
    
    name: r'cluster_auto_hold_min_accounts',
    required: false,
    includeIfNull: false,
  )


  final int? clusterAutoHoldMinAccounts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UpdateAdminAbuseSettingsRequest &&
      other.disposableSignup == disposableSignup &&
      other.inboxDedupe == inboxDedupe &&
      other.oauthSubDedupe == oauthSubDedupe &&
      other.customDomainMode == customDomainMode &&
      other.customDomainFreeCap == customDomainFreeCap &&
      other.aliasDomainMode == aliasDomainMode &&
      other.deviceDedupeMode == deviceDedupeMode &&
      other.deviceFreeCap == deviceFreeCap &&
      other.ipVelocityMode == ipVelocityMode &&
      other.ip24hFreeCap == ip24hFreeCap &&
      other.subnet24hFreeCap == subnet24hFreeCap &&
      other.referralGuardMode == referralGuardMode &&
      other.clusterAutoHoldMode == clusterAutoHoldMode &&
      other.clusterAutoHoldMinAccounts == clusterAutoHoldMinAccounts;

    @override
    int get hashCode =>
        disposableSignup.hashCode +
        inboxDedupe.hashCode +
        oauthSubDedupe.hashCode +
        customDomainMode.hashCode +
        customDomainFreeCap.hashCode +
        aliasDomainMode.hashCode +
        deviceDedupeMode.hashCode +
        deviceFreeCap.hashCode +
        ipVelocityMode.hashCode +
        ip24hFreeCap.hashCode +
        subnet24hFreeCap.hashCode +
        referralGuardMode.hashCode +
        clusterAutoHoldMode.hashCode +
        clusterAutoHoldMinAccounts.hashCode;

  factory UpdateAdminAbuseSettingsRequest.fromJson(Map<String, dynamic> json) => _$UpdateAdminAbuseSettingsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateAdminAbuseSettingsRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum UpdateAdminAbuseSettingsRequestDisposableSignupEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestDisposableSignupEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestInboxDedupeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestInboxDedupeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestOauthSubDedupeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestOauthSubDedupeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestCustomDomainModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestCustomDomainModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestAliasDomainModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestAliasDomainModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestDeviceDedupeModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestDeviceDedupeModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestIpVelocityModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestIpVelocityModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestReferralGuardModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestReferralGuardModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum(this.value);

final String value;

@override
String toString() => value;
}


