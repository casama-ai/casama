//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_list_totals.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgListTotals {
  /// Returns a new [AdminOrgListTotals] instance.
  AdminOrgListTotals({

    required  this.cost30dUsd,

    required  this.teamCost30dUsd,
  });

  @JsonKey(
    
    name: r'cost_30d_usd',
    required: true,
    includeIfNull: false,
  )


  final num cost30dUsd;



  @JsonKey(
    
    name: r'team_cost_30d_usd',
    required: true,
    includeIfNull: false,
  )


  final num teamCost30dUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgListTotals &&
      other.cost30dUsd == cost30dUsd &&
      other.teamCost30dUsd == teamCost30dUsd;

    @override
    int get hashCode =>
        cost30dUsd.hashCode +
        teamCost30dUsd.hashCode;

  factory AdminOrgListTotals.fromJson(Map<String, dynamic> json) => _$AdminOrgListTotalsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgListTotalsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

