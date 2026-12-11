//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/feedback_row.dart';
import 'package:casama_api/src/model/feedback_list_counts.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'feedback_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FeedbackList {
  /// Returns a new [FeedbackList] instance.
  FeedbackList({

    required  this.items,

     this.total,

     this.hasMore,

     this.counts,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<FeedbackRow> items;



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


  final FeedbackListCounts? counts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FeedbackList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.counts == counts;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        counts.hashCode;

  factory FeedbackList.fromJson(Map<String, dynamic> json) => _$FeedbackListFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

