//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/bundle_summary_event_payload_waited_items_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bundle_summary_event_payload.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BundleSummaryEventPayload {
  /// Returns a new [BundleSummaryEventPayload] instance.
  BundleSummaryEventPayload({

    required  this.stepsDone,

    required  this.stepsWaited,

    required  this.doneItems,

    required  this.waitedItems,
  });

          // minimum: 0
  @JsonKey(
    
    name: r'steps_done',
    required: true,
    includeIfNull: false,
  )


  final int stepsDone;



          // minimum: 0
  @JsonKey(
    
    name: r'steps_waited',
    required: true,
    includeIfNull: false,
  )


  final int stepsWaited;



  @JsonKey(
    
    name: r'done_items',
    required: true,
    includeIfNull: false,
  )


  final List<String> doneItems;



  @JsonKey(
    
    name: r'waited_items',
    required: true,
    includeIfNull: false,
  )


  final List<BundleSummaryEventPayloadWaitedItemsInner> waitedItems;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BundleSummaryEventPayload &&
      other.stepsDone == stepsDone &&
      other.stepsWaited == stepsWaited &&
      other.doneItems == doneItems &&
      other.waitedItems == waitedItems;

    @override
    int get hashCode =>
        stepsDone.hashCode +
        stepsWaited.hashCode +
        doneItems.hashCode +
        waitedItems.hashCode;

  factory BundleSummaryEventPayload.fromJson(Map<String, dynamic> json) => _$BundleSummaryEventPayloadFromJson(json);

  Map<String, dynamic> toJson() => _$BundleSummaryEventPayloadToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

