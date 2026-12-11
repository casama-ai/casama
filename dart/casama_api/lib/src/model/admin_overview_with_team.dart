//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_overview_with_team.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOverviewWithTeam {
  /// Returns a new [AdminOverviewWithTeam] instance.
  AdminOverviewWithTeam({

    required  this.users,

    required  this.orgs,

    required  this.bots,

    required  this.runs24h,

    required  this.failedRuns24h,

    required  this.cost24hUsd,
  });

  @JsonKey(
    
    name: r'users',
    required: true,
    includeIfNull: false,
  )


  final int users;



  @JsonKey(
    
    name: r'orgs',
    required: true,
    includeIfNull: false,
  )


  final int orgs;



  @JsonKey(
    
    name: r'bots',
    required: true,
    includeIfNull: false,
  )


  final int bots;



  @JsonKey(
    
    name: r'runs_24h',
    required: true,
    includeIfNull: false,
  )


  final int runs24h;



  @JsonKey(
    
    name: r'failed_runs_24h',
    required: true,
    includeIfNull: false,
  )


  final int failedRuns24h;



  @JsonKey(
    
    name: r'cost_24h_usd',
    required: true,
    includeIfNull: false,
  )


  final num cost24hUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOverviewWithTeam &&
      other.users == users &&
      other.orgs == orgs &&
      other.bots == bots &&
      other.runs24h == runs24h &&
      other.failedRuns24h == failedRuns24h &&
      other.cost24hUsd == cost24hUsd;

    @override
    int get hashCode =>
        users.hashCode +
        orgs.hashCode +
        bots.hashCode +
        runs24h.hashCode +
        failedRuns24h.hashCode +
        cost24hUsd.hashCode;

  factory AdminOverviewWithTeam.fromJson(Map<String, dynamic> json) => _$AdminOverviewWithTeamFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOverviewWithTeamToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

