//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_user_payment.dart';
import 'package:casama_api/src/model/admin_user_detail_usage.dart';
import 'package:casama_api/src/model/admin_user_comp_summary.dart';
import 'package:casama_api/src/model/admin_user_ticket_summary.dart';
import 'package:casama_api/src/model/admin_user_workspace_summary.dart';
import 'package:casama_api/src/model/admin_user_device_summary.dart';
import 'package:casama_api/src/model/admin_user_detail_online.dart';
import 'package:casama_api/src/model/admin_user_journey_summary.dart';
import 'package:casama_api/src/model/admin_user.dart';
import 'package:casama_api/src/model/admin_user_abuse_summary.dart';
import 'package:casama_api/src/model/admin_user_reset_summary.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_detail.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserDetail {
  /// Returns a new [AdminUserDetail] instance.
  AdminUserDetail({

    required  this.user,

    required  this.displayName,

    required  this.online,

    required  this.usage,

    required  this.workspaces,

    required  this.comps,

    required  this.recentResets,

    required  this.devices,

    required  this.journey,

    required  this.tickets,

    required  this.abuseEvents,

     this.payments,
  });

  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final AdminUser user;



  @JsonKey(
    
    name: r'display_name',
    required: true,
    includeIfNull: true,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'online',
    required: true,
    includeIfNull: true,
  )


  final AdminUserDetailOnline? online;



  @JsonKey(
    
    name: r'usage',
    required: true,
    includeIfNull: false,
  )


  final AdminUserDetailUsage usage;



  @JsonKey(
    
    name: r'workspaces',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserWorkspaceSummary> workspaces;



  @JsonKey(
    
    name: r'comps',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserCompSummary> comps;



  @JsonKey(
    
    name: r'recent_resets',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserResetSummary> recentResets;



  @JsonKey(
    
    name: r'devices',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserDeviceSummary> devices;



  @JsonKey(
    
    name: r'journey',
    required: true,
    includeIfNull: true,
  )


  final AdminUserJourneySummary? journey;



  @JsonKey(
    
    name: r'tickets',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserTicketSummary> tickets;



  @JsonKey(
    
    name: r'abuse_events',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserAbuseSummary> abuseEvents;



  @JsonKey(
    
    name: r'payments',
    required: false,
    includeIfNull: false,
  )


  final List<AdminUserPayment>? payments;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserDetail &&
      other.user == user &&
      other.displayName == displayName &&
      other.online == online &&
      other.usage == usage &&
      other.workspaces == workspaces &&
      other.comps == comps &&
      other.recentResets == recentResets &&
      other.devices == devices &&
      other.journey == journey &&
      other.tickets == tickets &&
      other.abuseEvents == abuseEvents &&
      other.payments == payments;

    @override
    int get hashCode =>
        user.hashCode +
        (displayName == null ? 0 : displayName.hashCode) +
        (online == null ? 0 : online.hashCode) +
        usage.hashCode +
        workspaces.hashCode +
        comps.hashCode +
        recentResets.hashCode +
        devices.hashCode +
        (journey == null ? 0 : journey.hashCode) +
        tickets.hashCode +
        abuseEvents.hashCode +
        payments.hashCode;

  factory AdminUserDetail.fromJson(Map<String, dynamic> json) => _$AdminUserDetailFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserDetailToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

