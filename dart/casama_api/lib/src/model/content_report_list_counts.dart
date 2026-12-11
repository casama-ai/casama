//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'content_report_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContentReportListCounts {
  /// Returns a new [ContentReportListCounts] instance.
  ContentReportListCounts({

    required  this.open,

    required  this.actioned,

    required  this.dismissed,

    required  this.done,

    required  this.all,
  });

  @JsonKey(
    
    name: r'open',
    required: true,
    includeIfNull: false,
  )


  final int open;



  @JsonKey(
    
    name: r'actioned',
    required: true,
    includeIfNull: false,
  )


  final int actioned;



  @JsonKey(
    
    name: r'dismissed',
    required: true,
    includeIfNull: false,
  )


  final int dismissed;



  @JsonKey(
    
    name: r'done',
    required: true,
    includeIfNull: false,
  )


  final int done;



  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContentReportListCounts &&
      other.open == open &&
      other.actioned == actioned &&
      other.dismissed == dismissed &&
      other.done == done &&
      other.all == all;

    @override
    int get hashCode =>
        open.hashCode +
        actioned.hashCode +
        dismissed.hashCode +
        done.hashCode +
        all.hashCode;

  factory ContentReportListCounts.fromJson(Map<String, dynamic> json) => _$ContentReportListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$ContentReportListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

