//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_daily_runs.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgDailyRuns {
  /// Returns a new [AdminOrgDailyRuns] instance.
  AdminOrgDailyRuns({

    required  this.date,

    required  this.runs,

    required  this.failed,
  });

  @JsonKey(
    
    name: r'date',
    required: true,
    includeIfNull: false,
  )


  final String date;



  @JsonKey(
    
    name: r'runs',
    required: true,
    includeIfNull: false,
  )


  final int runs;



  @JsonKey(
    
    name: r'failed',
    required: true,
    includeIfNull: false,
  )


  final int failed;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgDailyRuns &&
      other.date == date &&
      other.runs == runs &&
      other.failed == failed;

    @override
    int get hashCode =>
        date.hashCode +
        runs.hashCode +
        failed.hashCode;

  factory AdminOrgDailyRuns.fromJson(Map<String, dynamic> json) => _$AdminOrgDailyRunsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgDailyRunsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

