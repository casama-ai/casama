//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_usage_slice.dart';
import 'package:casama_api/src/model/admin_user_daily_activity.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_detail_usage.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserDetailUsage {
  /// Returns a new [AdminUserDetailUsage] instance.
  AdminUserDetailUsage({

    required  this.cost7dUsd,

    required  this.cost30dUsd,

    required  this.costAllUsd,

    required  this.charged30dUsd,

    required  this.messagesTotal,

    required  this.messages30d,

    required  this.runs30d,

    required  this.failedRuns30d,

    required  this.activeDays30d,

    required  this.byKind30d,

    required  this.topModels30d,

    required  this.byDay14d,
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
    
    name: r'messages_total',
    required: true,
    includeIfNull: false,
  )


  final int messagesTotal;



  @JsonKey(
    
    name: r'messages_30d',
    required: true,
    includeIfNull: false,
  )


  final int messages30d;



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
    
    name: r'active_days_30d',
    required: true,
    includeIfNull: false,
  )


  final int activeDays30d;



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
    
    name: r'by_day_14d',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserDailyActivity> byDay14d;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserDetailUsage &&
      other.cost7dUsd == cost7dUsd &&
      other.cost30dUsd == cost30dUsd &&
      other.costAllUsd == costAllUsd &&
      other.charged30dUsd == charged30dUsd &&
      other.messagesTotal == messagesTotal &&
      other.messages30d == messages30d &&
      other.runs30d == runs30d &&
      other.failedRuns30d == failedRuns30d &&
      other.activeDays30d == activeDays30d &&
      other.byKind30d == byKind30d &&
      other.topModels30d == topModels30d &&
      other.byDay14d == byDay14d;

    @override
    int get hashCode =>
        cost7dUsd.hashCode +
        cost30dUsd.hashCode +
        costAllUsd.hashCode +
        charged30dUsd.hashCode +
        messagesTotal.hashCode +
        messages30d.hashCode +
        runs30d.hashCode +
        failedRuns30d.hashCode +
        activeDays30d.hashCode +
        byKind30d.hashCode +
        topModels30d.hashCode +
        byDay14d.hashCode;

  factory AdminUserDetailUsage.fromJson(Map<String, dynamic> json) => _$AdminUserDetailUsageFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserDetailUsageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

