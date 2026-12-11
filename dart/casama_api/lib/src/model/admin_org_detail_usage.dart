//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_org_daily_runs.dart';
import 'package:casama_api/src/model/admin_usage_slice.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_detail_usage.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgDetailUsage {
  /// Returns a new [AdminOrgDetailUsage] instance.
  AdminOrgDetailUsage({

    required  this.cost7dUsd,

    required  this.cost30dUsd,

    required  this.costAllUsd,

    required  this.charged30dUsd,

    required  this.runs30d,

    required  this.failedRuns30d,

    required  this.byKind30d,

    required  this.topModels30d,

     this.messages30d,

     this.computerHours30d,

     this.byDay14d,
  });

  @JsonKey(
    
    name: r'cost_7d_usd',
    required: true,
    includeIfNull: false,
  )


  final num cost7dUsd;



  @JsonKey(
    
    name: r'cost_30d_usd',
    required: true,
    includeIfNull: false,
  )


  final num cost30dUsd;



  @JsonKey(
    
    name: r'cost_all_usd',
    required: true,
    includeIfNull: false,
  )


  final num costAllUsd;



  @JsonKey(
    
    name: r'charged_30d_usd',
    required: true,
    includeIfNull: false,
  )


  final num charged30dUsd;



  @JsonKey(
    
    name: r'runs_30d',
    required: true,
    includeIfNull: false,
  )


  final int runs30d;



  @JsonKey(
    
    name: r'failed_runs_30d',
    required: true,
    includeIfNull: false,
  )


  final int failedRuns30d;



  @JsonKey(
    
    name: r'by_kind_30d',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUsageSlice> byKind30d;



  @JsonKey(
    
    name: r'top_models_30d',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUsageSlice> topModels30d;



  @JsonKey(
    
    name: r'messages_30d',
    required: false,
    includeIfNull: false,
  )


  final int? messages30d;



  @JsonKey(
    
    name: r'computer_hours_30d',
    required: false,
    includeIfNull: false,
  )


  final num? computerHours30d;



  @JsonKey(
    
    name: r'by_day_14d',
    required: false,
    includeIfNull: false,
  )


  final List<AdminOrgDailyRuns>? byDay14d;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgDetailUsage &&
      other.cost7dUsd == cost7dUsd &&
      other.cost30dUsd == cost30dUsd &&
      other.costAllUsd == costAllUsd &&
      other.charged30dUsd == charged30dUsd &&
      other.runs30d == runs30d &&
      other.failedRuns30d == failedRuns30d &&
      other.byKind30d == byKind30d &&
      other.topModels30d == topModels30d &&
      other.messages30d == messages30d &&
      other.computerHours30d == computerHours30d &&
      other.byDay14d == byDay14d;

    @override
    int get hashCode =>
        cost7dUsd.hashCode +
        cost30dUsd.hashCode +
        costAllUsd.hashCode +
        charged30dUsd.hashCode +
        runs30d.hashCode +
        failedRuns30d.hashCode +
        byKind30d.hashCode +
        topModels30d.hashCode +
        messages30d.hashCode +
        computerHours30d.hashCode +
        byDay14d.hashCode;

  factory AdminOrgDetailUsage.fromJson(Map<String, dynamic> json) => _$AdminOrgDetailUsageFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgDetailUsageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

