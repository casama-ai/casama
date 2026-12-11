//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/content_report_list_counts.dart';
import 'package:casama_api/src/model/content_report.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'content_report_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContentReportList {
  /// Returns a new [ContentReportList] instance.
  ContentReportList({

    required  this.items,

     this.total,

     this.hasMore,

     this.counts,

     this.countsByKind,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<ContentReport> items;



  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'has_more',
    required: false,
    includeIfNull: false,
  )


  final bool? hasMore;



  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final ContentReportListCounts? counts;



  @JsonKey(
    
    name: r'counts_by_kind',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? countsByKind;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContentReportList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.counts == counts &&
      other.countsByKind == countsByKind;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        counts.hashCode +
        countsByKind.hashCode;

  factory ContentReportList.fromJson(Map<String, dynamic> json) => _$ContentReportListFromJson(json);

  Map<String, dynamic> toJson() => _$ContentReportListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

