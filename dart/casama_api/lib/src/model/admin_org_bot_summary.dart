//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_bot_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgBotSummary {
  /// Returns a new [AdminOrgBotSummary] instance.
  AdminOrgBotSummary({

    required  this.id,

    required  this.name,

    required  this.createdAt,

     this.runs30d,

     this.failedRuns30d,

     this.messages30d,

     this.lastRunAt,

     this.model,

     this.channels,

     this.archived,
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
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'runs_30d',
    required: false,
    includeIfNull: false,
  )


  final int? runs30d;



  @JsonKey(
    
    name: r'failed_runs_30d',
    required: false,
    includeIfNull: false,
  )


  final int? failedRuns30d;



  @JsonKey(
    
    name: r'messages_30d',
    required: false,
    includeIfNull: false,
  )


  final int? messages30d;



  @JsonKey(
    
    name: r'last_run_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastRunAt;



  @JsonKey(
    
    name: r'model',
    required: false,
    includeIfNull: false,
  )


  final String? model;



  @JsonKey(
    
    name: r'channels',
    required: false,
    includeIfNull: false,
  )


  final List<String>? channels;



  @JsonKey(
    
    name: r'archived',
    required: false,
    includeIfNull: false,
  )


  final bool? archived;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgBotSummary &&
      other.id == id &&
      other.name == name &&
      other.createdAt == createdAt &&
      other.runs30d == runs30d &&
      other.failedRuns30d == failedRuns30d &&
      other.messages30d == messages30d &&
      other.lastRunAt == lastRunAt &&
      other.model == model &&
      other.channels == channels &&
      other.archived == archived;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        createdAt.hashCode +
        runs30d.hashCode +
        failedRuns30d.hashCode +
        messages30d.hashCode +
        (lastRunAt == null ? 0 : lastRunAt.hashCode) +
        (model == null ? 0 : model.hashCode) +
        channels.hashCode +
        archived.hashCode;

  factory AdminOrgBotSummary.fromJson(Map<String, dynamic> json) => _$AdminOrgBotSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgBotSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

