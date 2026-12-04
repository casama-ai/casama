//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'anti_abuse_settings.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AntiAbuseSettings {
  /// Returns a new [AntiAbuseSettings] instance.
  AntiAbuseSettings({

    required  this.disposableSignup,

    required  this.inboxDedupe,

    required  this.oauthSubDedupe,

    required  this.customDomainMode,

    required  this.customDomainFreeCap,

    required  this.aliasDomainMode,

    required  this.deviceDedupeMode,

    required  this.deviceFreeCap,

    required  this.ipVelocityMode,

    required  this.ip24hFreeCap,

    required  this.subnet24hFreeCap,

    required  this.referralGuardMode,

    required  this.clusterAutoHoldMode,

    required  this.clusterAutoHoldMinAccounts,
  });

  @JsonKey(
    
    name: r'disposable_signup',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsDisposableSignupEnum disposableSignup;



  @JsonKey(
    
    name: r'inbox_dedupe',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsInboxDedupeEnum inboxDedupe;



  @JsonKey(
    
    name: r'oauth_sub_dedupe',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsOauthSubDedupeEnum oauthSubDedupe;



  @JsonKey(
    
    name: r'custom_domain_mode',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsCustomDomainModeEnum customDomainMode;



          // minimum: 0
          // maximum: 100
  @JsonKey(
    
    name: r'custom_domain_free_cap',
    required: true,
    includeIfNull: false,
  )


  final int customDomainFreeCap;



  @JsonKey(
    
    name: r'alias_domain_mode',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsAliasDomainModeEnum aliasDomainMode;



  @JsonKey(
    
    name: r'device_dedupe_mode',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsDeviceDedupeModeEnum deviceDedupeMode;



          // minimum: 1
          // maximum: 20
  @JsonKey(
    
    name: r'device_free_cap',
    required: true,
    includeIfNull: false,
  )


  final int deviceFreeCap;



  @JsonKey(
    
    name: r'ip_velocity_mode',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsIpVelocityModeEnum ipVelocityMode;



          // minimum: 1
          // maximum: 100
  @JsonKey(
    
    name: r'ip_24h_free_cap',
    required: true,
    includeIfNull: false,
  )


  final int ip24hFreeCap;



          // minimum: 1
          // maximum: 200
  @JsonKey(
    
    name: r'subnet_24h_free_cap',
    required: true,
    includeIfNull: false,
  )


  final int subnet24hFreeCap;



  @JsonKey(
    
    name: r'referral_guard_mode',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsReferralGuardModeEnum referralGuardMode;



  @JsonKey(
    
    name: r'cluster_auto_hold_mode',
    required: true,
    includeIfNull: false,
  )


  final AntiAbuseSettingsClusterAutoHoldModeEnum clusterAutoHoldMode;



          // minimum: 2
          // maximum: 20
  @JsonKey(
    
    name: r'cluster_auto_hold_min_accounts',
    required: true,
    includeIfNull: false,
  )


  final int clusterAutoHoldMinAccounts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AntiAbuseSettings &&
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

  factory AntiAbuseSettings.fromJson(Map<String, dynamic> json) => _$AntiAbuseSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$AntiAbuseSettingsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AntiAbuseSettingsDisposableSignupEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsDisposableSignupEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsInboxDedupeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsInboxDedupeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsOauthSubDedupeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsOauthSubDedupeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsCustomDomainModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsCustomDomainModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsAliasDomainModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsAliasDomainModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsDeviceDedupeModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsDeviceDedupeModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsIpVelocityModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsIpVelocityModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsReferralGuardModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsReferralGuardModeEnum(this.value);

final String value;

@override
String toString() => value;
}



enum AntiAbuseSettingsClusterAutoHoldModeEnum {
@JsonValue(r'off')
off(r'off'),
@JsonValue(r'shadow')
shadow(r'shadow'),
@JsonValue(r'enforce')
enforce(r'enforce');

const AntiAbuseSettingsClusterAutoHoldModeEnum(this.value);

final String value;

@override
String toString() => value;
}


