//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_cost_plan_margin.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminCostPlanMargin {
  /// Returns a new [AdminCostPlanMargin] instance.
  AdminCostPlanMargin({

    required  this.planCode,

    required  this.workspaces,

    required  this.costUsd,

    required  this.revenueUsd,

    required  this.netRevenueUsd,

    required  this.marginUsd,
  });

  @JsonKey(
    
    name: r'plan_code',
    required: true,
    includeIfNull: false,
  )


  final String planCode;



      /// Workspaces with cost
  @JsonKey(
    
    name: r'workspaces',
    required: true,
    includeIfNull: false,
  )


  final int workspaces;



  @JsonKey(
    
    name: r'cost_usd',
    required: true,
    includeIfNull: false,
  )


  final num costUsd;



      /// Charged in the period, refunds off
  @JsonKey(
    
    name: r'revenue_usd',
    required: true,
    includeIfNull: false,
  )


  final num revenueUsd;



  @JsonKey(
    
    name: r'net_revenue_usd',
    required: true,
    includeIfNull: false,
  )


  final num netRevenueUsd;



      /// net_revenue_usd minus cost_usd
  @JsonKey(
    
    name: r'margin_usd',
    required: true,
    includeIfNull: false,
  )


  final num marginUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminCostPlanMargin &&
      other.planCode == planCode &&
      other.workspaces == workspaces &&
      other.costUsd == costUsd &&
      other.revenueUsd == revenueUsd &&
      other.netRevenueUsd == netRevenueUsd &&
      other.marginUsd == marginUsd;

    @override
    int get hashCode =>
        planCode.hashCode +
        workspaces.hashCode +
        costUsd.hashCode +
        revenueUsd.hashCode +
        netRevenueUsd.hashCode +
        marginUsd.hashCode;

  factory AdminCostPlanMargin.fromJson(Map<String, dynamic> json) => _$AdminCostPlanMarginFromJson(json);

  Map<String, dynamic> toJson() => _$AdminCostPlanMarginToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

