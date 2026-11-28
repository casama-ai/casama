//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bundle_summary_event_payload_waited_items_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BundleSummaryEventPayloadWaitedItemsInner {
  /// Returns a new [BundleSummaryEventPayloadWaitedItemsInner] instance.
  BundleSummaryEventPayloadWaitedItemsInner({

    required  this.approvalId,

    required  this.tool,

    required  this.summary,
  });

  @JsonKey(
    
    name: r'approval_id',
    required: true,
    includeIfNull: false,
  )


  final String approvalId;



  @JsonKey(
    
    name: r'tool',
    required: true,
    includeIfNull: false,
  )


  final String tool;



  @JsonKey(
    
    name: r'summary',
    required: true,
    includeIfNull: false,
  )


  final String summary;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BundleSummaryEventPayloadWaitedItemsInner &&
      other.approvalId == approvalId &&
      other.tool == tool &&
      other.summary == summary;

    @override
    int get hashCode =>
        approvalId.hashCode +
        tool.hashCode +
        summary.hashCode;

  factory BundleSummaryEventPayloadWaitedItemsInner.fromJson(Map<String, dynamic> json) => _$BundleSummaryEventPayloadWaitedItemsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$BundleSummaryEventPayloadWaitedItemsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

