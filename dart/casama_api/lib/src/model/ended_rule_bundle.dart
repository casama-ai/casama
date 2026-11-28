//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ended_rule_bundle.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EndedRuleBundle {
  /// Returns a new [EndedRuleBundle] instance.
  EndedRuleBundle({

    required  this.ended,
  });

          // minimum: 0
  @JsonKey(
    
    name: r'ended',
    required: true,
    includeIfNull: false,
  )


  final int ended;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EndedRuleBundle &&
      other.ended == ended;

    @override
    int get hashCode =>
        ended.hashCode;

  factory EndedRuleBundle.fromJson(Map<String, dynamic> json) => _$EndedRuleBundleFromJson(json);

  Map<String, dynamic> toJson() => _$EndedRuleBundleToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

