//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/wipe_user_result_store_plans_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wipe_user_result.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WipeUserResult {
  /// Returns a new [WipeUserResult] instance.
  WipeUserResult({

    required  this.email,

    required  this.orgsDeleted,

    required  this.botsDeleted,

    required  this.computersDeleted,

    required  this.resetEligibility,

    required  this.storePlans,
  });

  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: true,
  )


  final String? email;



  @JsonKey(
    
    name: r'orgs_deleted',
    required: true,
    includeIfNull: false,
  )


  final int orgsDeleted;



  @JsonKey(
    
    name: r'bots_deleted',
    required: true,
    includeIfNull: false,
  )


  final int botsDeleted;



  @JsonKey(
    
    name: r'computers_deleted',
    required: true,
    includeIfNull: false,
  )


  final int computersDeleted;



  @JsonKey(
    
    name: r'reset_eligibility',
    required: true,
    includeIfNull: false,
  )


  final bool resetEligibility;



  @JsonKey(
    
    name: r'store_plans',
    required: true,
    includeIfNull: false,
  )


  final List<WipeUserResultStorePlansInner> storePlans;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WipeUserResult &&
      other.email == email &&
      other.orgsDeleted == orgsDeleted &&
      other.botsDeleted == botsDeleted &&
      other.computersDeleted == computersDeleted &&
      other.resetEligibility == resetEligibility &&
      other.storePlans == storePlans;

    @override
    int get hashCode =>
        (email == null ? 0 : email.hashCode) +
        orgsDeleted.hashCode +
        botsDeleted.hashCode +
        computersDeleted.hashCode +
        resetEligibility.hashCode +
        storePlans.hashCode;

  factory WipeUserResult.fromJson(Map<String, dynamic> json) => _$WipeUserResultFromJson(json);

  Map<String, dynamic> toJson() => _$WipeUserResultToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

