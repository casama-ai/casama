//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/permission_bundle_item_decision.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'approval_decision_request_bundle.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApprovalDecisionRequestBundle {
  /// Returns a new [ApprovalDecisionRequestBundle] instance.
  ApprovalDecisionRequestBundle({

     this.until,

     this.items,
  });

  @JsonKey(
    
    name: r'until',
    required: false,
    includeIfNull: false,
  )


  final DateTime? until;



  @JsonKey(
    
    name: r'items',
    required: false,
    includeIfNull: false,
  )


  final List<PermissionBundleItemDecision>? items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ApprovalDecisionRequestBundle &&
      other.until == until &&
      other.items == items;

    @override
    int get hashCode =>
        until.hashCode +
        items.hashCode;

  factory ApprovalDecisionRequestBundle.fromJson(Map<String, dynamic> json) => _$ApprovalDecisionRequestBundleFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovalDecisionRequestBundleToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

