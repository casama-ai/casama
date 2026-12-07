//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wipe_user_result_store_plans_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WipeUserResultStorePlansInner {
  /// Returns a new [WipeUserResultStorePlansInner] instance.
  WipeUserResultStorePlansInner({

    required  this.source_,

    required  this.plan,
  });

  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: false,
  )


  final String source_;



  @JsonKey(
    
    name: r'plan',
    required: true,
    includeIfNull: false,
  )


  final String plan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WipeUserResultStorePlansInner &&
      other.source_ == source_ &&
      other.plan == plan;

    @override
    int get hashCode =>
        source_.hashCode +
        plan.hashCode;

  factory WipeUserResultStorePlansInner.fromJson(Map<String, dynamic> json) => _$WipeUserResultStorePlansInnerFromJson(json);

  Map<String, dynamic> toJson() => _$WipeUserResultStorePlansInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

