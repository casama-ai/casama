//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_org_member_summary.dart';
import 'package:casama_api/src/model/admin_org_computer_summary.dart';
import 'package:casama_api/src/model/admin_org_mail_summary.dart';
import 'package:casama_api/src/model/admin_user_comp_summary.dart';
import 'package:casama_api/src/model/admin_org.dart';
import 'package:casama_api/src/model/admin_org_channel_summary.dart';
import 'package:casama_api/src/model/admin_org_detail_usage.dart';
import 'package:casama_api/src/model/admin_org_bot_summary.dart';
import 'package:casama_api/src/model/admin_org_domain_summary.dart';
import 'package:casama_api/src/model/admin_org_detail_totals.dart';
import 'package:casama_api/src/model/admin_user_abuse_summary.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_detail.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgDetail {
  /// Returns a new [AdminOrgDetail] instance.
  AdminOrgDetail({

    required  this.org,

    required  this.planStatus,

    required  this.creditBalanceUsd,

    required  this.freeCreditsWithheld,

    required  this.usage,

     this.createdAt,

    required  this.members,

    required  this.bots,

    required  this.domains,

    required  this.mailAddresses,

    required  this.comps,

    required  this.abuseEvents,

     this.channels,

     this.computers,

     this.totals,
  });

  @JsonKey(
    
    name: r'org',
    required: true,
    includeIfNull: false,
  )


  final AdminOrg org;



  @JsonKey(
    
    name: r'plan_status',
    required: true,
    includeIfNull: true,
  )


  final String? planStatus;



  @JsonKey(
    
    name: r'credit_balance_usd',
    required: true,
    includeIfNull: false,
  )


  final num creditBalanceUsd;



  @JsonKey(
    
    name: r'free_credits_withheld',
    required: true,
    includeIfNull: false,
  )


  final bool freeCreditsWithheld;



  @JsonKey(
    
    name: r'usage',
    required: true,
    includeIfNull: false,
  )


  final AdminOrgDetailUsage usage;



  @JsonKey(
    
    name: r'created_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'members',
    required: true,
    includeIfNull: false,
  )


  final List<AdminOrgMemberSummary> members;



  @JsonKey(
    
    name: r'bots',
    required: true,
    includeIfNull: false,
  )


  final List<AdminOrgBotSummary> bots;



  @JsonKey(
    
    name: r'domains',
    required: true,
    includeIfNull: false,
  )


  final List<AdminOrgDomainSummary> domains;



  @JsonKey(
    
    name: r'mail_addresses',
    required: true,
    includeIfNull: false,
  )


  final List<AdminOrgMailSummary> mailAddresses;



  @JsonKey(
    
    name: r'comps',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserCompSummary> comps;



  @JsonKey(
    
    name: r'abuse_events',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserAbuseSummary> abuseEvents;



  @JsonKey(
    
    name: r'channels',
    required: false,
    includeIfNull: false,
  )


  final List<AdminOrgChannelSummary>? channels;



  @JsonKey(
    
    name: r'computers',
    required: false,
    includeIfNull: false,
  )


  final List<AdminOrgComputerSummary>? computers;



  @JsonKey(
    
    name: r'totals',
    required: false,
    includeIfNull: false,
  )


  final AdminOrgDetailTotals? totals;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgDetail &&
      other.org == org &&
      other.planStatus == planStatus &&
      other.creditBalanceUsd == creditBalanceUsd &&
      other.freeCreditsWithheld == freeCreditsWithheld &&
      other.usage == usage &&
      other.createdAt == createdAt &&
      other.members == members &&
      other.bots == bots &&
      other.domains == domains &&
      other.mailAddresses == mailAddresses &&
      other.comps == comps &&
      other.abuseEvents == abuseEvents &&
      other.channels == channels &&
      other.computers == computers &&
      other.totals == totals;

    @override
    int get hashCode =>
        org.hashCode +
        (planStatus == null ? 0 : planStatus.hashCode) +
        creditBalanceUsd.hashCode +
        freeCreditsWithheld.hashCode +
        usage.hashCode +
        (createdAt == null ? 0 : createdAt.hashCode) +
        members.hashCode +
        bots.hashCode +
        domains.hashCode +
        mailAddresses.hashCode +
        comps.hashCode +
        abuseEvents.hashCode +
        channels.hashCode +
        computers.hashCode +
        totals.hashCode;

  factory AdminOrgDetail.fromJson(Map<String, dynamic> json) => _$AdminOrgDetailFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgDetailToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

