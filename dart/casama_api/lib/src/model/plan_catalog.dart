//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/credit_pack.dart';
import 'package:casama_api/src/model/plan.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'plan_catalog.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlanCatalog {
  /// Returns a new [PlanCatalog] instance.
  PlanCatalog({

    required  this.enabled,

    required  this.plans,

    required  this.packs,

     this.country,

     this.regionalPricing,
  });

  @JsonKey(
    
    name: r'enabled',
    required: true,
    includeIfNull: false,
  )


  final bool enabled;



  @JsonKey(
    
    name: r'plans',
    required: true,
    includeIfNull: false,
  )


  final List<Plan> plans;



  @JsonKey(
    
    name: r'packs',
    required: true,
    includeIfNull: false,
  )


  final List<CreditPack> packs;



  @JsonKey(
    
    name: r'country',
    required: false,
    includeIfNull: false,
  )


  final String? country;



  @JsonKey(
    
    name: r'regional_pricing',
    required: false,
    includeIfNull: false,
  )


  final bool? regionalPricing;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PlanCatalog &&
      other.enabled == enabled &&
      other.plans == plans &&
      other.packs == packs &&
      other.country == country &&
      other.regionalPricing == regionalPricing;

    @override
    int get hashCode =>
        enabled.hashCode +
        plans.hashCode +
        packs.hashCode +
        (country == null ? 0 : country.hashCode) +
        regionalPricing.hashCode;

  factory PlanCatalog.fromJson(Map<String, dynamic> json) => _$PlanCatalogFromJson(json);

  Map<String, dynamic> toJson() => _$PlanCatalogToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

