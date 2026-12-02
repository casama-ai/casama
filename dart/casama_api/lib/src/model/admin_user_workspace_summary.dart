//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_workspace_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserWorkspaceSummary {
  /// Returns a new [AdminUserWorkspaceSummary] instance.
  AdminUserWorkspaceSummary({

    required  this.id,

    required  this.name,

    required  this.role,

    required  this.planCode,

    required  this.planStatus,

    required  this.bots,

    required  this.members,

    required  this.cost30dUsd,

    required  this.creditBalanceUsd,

    required  this.monthlyCapUsd,

    required  this.suspendedAt,

    required  this.suspendedReason,

    required  this.freeCreditsWithheld,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  )


  final String role;



  @JsonKey(
    
    name: r'plan_code',
    required: true,
    includeIfNull: true,
  )


  final String? planCode;



  @JsonKey(
    
    name: r'plan_status',
    required: true,
    includeIfNull: true,
  )


  final String? planStatus;



  @JsonKey(
    
    name: r'bots',
    required: true,
    includeIfNull: false,
  )


  final int bots;



  @JsonKey(
    
    name: r'members',
    required: true,
    includeIfNull: false,
  )


  final int members;



  @JsonKey(
    
    name: r'cost_30d_usd',
    required: true,
    includeIfNull: false,
  )


  final num cost30dUsd;



  @JsonKey(
    
    name: r'credit_balance_usd',
    required: true,
    includeIfNull: false,
  )


  final num creditBalanceUsd;



  @JsonKey(
    
    name: r'monthly_cap_usd',
    required: true,
    includeIfNull: true,
  )


  final num? monthlyCapUsd;



  @JsonKey(
    
    name: r'suspended_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? suspendedAt;



  @JsonKey(
    
    name: r'suspended_reason',
    required: true,
    includeIfNull: true,
  )


  final String? suspendedReason;



  @JsonKey(
    
    name: r'free_credits_withheld',
    required: true,
    includeIfNull: false,
  )


  final bool freeCreditsWithheld;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserWorkspaceSummary &&
      other.id == id &&
      other.name == name &&
      other.role == role &&
      other.planCode == planCode &&
      other.planStatus == planStatus &&
      other.bots == bots &&
      other.members == members &&
      other.cost30dUsd == cost30dUsd &&
      other.creditBalanceUsd == creditBalanceUsd &&
      other.monthlyCapUsd == monthlyCapUsd &&
      other.suspendedAt == suspendedAt &&
      other.suspendedReason == suspendedReason &&
      other.freeCreditsWithheld == freeCreditsWithheld;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        role.hashCode +
        (planCode == null ? 0 : planCode.hashCode) +
        (planStatus == null ? 0 : planStatus.hashCode) +
        bots.hashCode +
        members.hashCode +
        cost30dUsd.hashCode +
        creditBalanceUsd.hashCode +
        (monthlyCapUsd == null ? 0 : monthlyCapUsd.hashCode) +
        (suspendedAt == null ? 0 : suspendedAt.hashCode) +
        (suspendedReason == null ? 0 : suspendedReason.hashCode) +
        freeCreditsWithheld.hashCode;

  factory AdminUserWorkspaceSummary.fromJson(Map<String, dynamic> json) => _$AdminUserWorkspaceSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserWorkspaceSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

