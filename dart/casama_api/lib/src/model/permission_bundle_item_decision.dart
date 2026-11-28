//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/action_rule_target.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'permission_bundle_item_decision.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PermissionBundleItemDecision {
  /// Returns a new [PermissionBundleItemDecision] instance.
  PermissionBundleItemDecision({

    required  this.matchKind,

    required  this.matchValue,

     this.target,
  });

  @JsonKey(
    
    name: r'match_kind',
    required: true,
    includeIfNull: false,
  )


  final PermissionBundleItemDecisionMatchKindEnum matchKind;



  @JsonKey(
    
    name: r'match_value',
    required: true,
    includeIfNull: false,
  )


  final String matchValue;



  @JsonKey(
    
    name: r'target',
    required: false,
    includeIfNull: false,
  )


  final ActionRuleTarget? target;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PermissionBundleItemDecision &&
      other.matchKind == matchKind &&
      other.matchValue == matchValue &&
      other.target == target;

    @override
    int get hashCode =>
        matchKind.hashCode +
        matchValue.hashCode +
        (target == null ? 0 : target.hashCode);

  factory PermissionBundleItemDecision.fromJson(Map<String, dynamic> json) => _$PermissionBundleItemDecisionFromJson(json);

  Map<String, dynamic> toJson() => _$PermissionBundleItemDecisionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PermissionBundleItemDecisionMatchKindEnum {
@JsonValue(r'tool')
tool(r'tool'),
@JsonValue(r'group')
group(r'group'),
@JsonValue(r'category')
category(r'category');

const PermissionBundleItemDecisionMatchKindEnum(this.value);

final String value;

@override
String toString() => value;
}


