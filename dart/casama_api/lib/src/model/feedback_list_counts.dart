//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'feedback_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FeedbackListCounts {
  /// Returns a new [FeedbackListCounts] instance.
  FeedbackListCounts({

    required  this.new_,

    required  this.read,

    required  this.done,

    required  this.all,
  });

  @JsonKey(
    
    name: r'new',
    required: true,
    includeIfNull: false,
  )


  final int new_;



  @JsonKey(
    
    name: r'read',
    required: true,
    includeIfNull: false,
  )


  final int read;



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
    bool operator ==(Object other) => identical(this, other) || other is FeedbackListCounts &&
      other.new_ == new_ &&
      other.read == read &&
      other.done == done &&
      other.all == all;

    @override
    int get hashCode =>
        new_.hashCode +
        read.hashCode +
        done.hashCode +
        all.hashCode;

  factory FeedbackListCounts.fromJson(Map<String, dynamic> json) => _$FeedbackListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

