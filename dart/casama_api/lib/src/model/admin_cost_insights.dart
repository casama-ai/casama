//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_cost_plan_margin.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_cost_insights.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminCostInsights {
  /// Returns a new [AdminCostInsights] instance.
  AdminCostInsights({

    required  this.activeUsers,

    required  this.costPerActiveUserUsd,

    required  this.plans,
  });

      /// People who typed a message in the period
  @JsonKey(
    
    name: r'active_users',
    required: true,
    includeIfNull: false,
  )


  final int activeUsers;



  @JsonKey(
    
    name: r'cost_per_active_user_usd',
    required: true,
    includeIfNull: true,
  )


  final num? costPerActiveUserUsd;



  @JsonKey(
    
    name: r'plans',
    required: true,
    includeIfNull: false,
  )


  final List<AdminCostPlanMargin> plans;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminCostInsights &&
      other.activeUsers == activeUsers &&
      other.costPerActiveUserUsd == costPerActiveUserUsd &&
      other.plans == plans;

    @override
    int get hashCode =>
        activeUsers.hashCode +
        (costPerActiveUserUsd == null ? 0 : costPerActiveUserUsd.hashCode) +
        plans.hashCode;

  factory AdminCostInsights.fromJson(Map<String, dynamic> json) => _$AdminCostInsightsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminCostInsightsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

