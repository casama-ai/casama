//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_revenue_code.dart';
import 'package:casama_api/src/model/admin_revenue_reset.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_promotions.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenuePromotions {
  /// Returns a new [AdminRevenuePromotions] instance.
  AdminRevenuePromotions({

    required  this.codes,

    required  this.compsStarted,

    required  this.compsPaid,

    required  this.resets,
  });

  @JsonKey(
    
    name: r'codes',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenueCode> codes;



      /// Free plans given in the period
  @JsonKey(
    
    name: r'comps_started',
    required: true,
    includeIfNull: false,
  )


  final int compsStarted;



      /// Of them, workspaces with a paid charge after the free plan
  @JsonKey(
    
    name: r'comps_paid',
    required: true,
    includeIfNull: false,
  )


  final int compsPaid;



  @JsonKey(
    
    name: r'resets',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenueReset> resets;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenuePromotions &&
      other.codes == codes &&
      other.compsStarted == compsStarted &&
      other.compsPaid == compsPaid &&
      other.resets == resets;

    @override
    int get hashCode =>
        codes.hashCode +
        compsStarted.hashCode +
        compsPaid.hashCode +
        resets.hashCode;

  factory AdminRevenuePromotions.fromJson(Map<String, dynamic> json) => _$AdminRevenuePromotionsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenuePromotionsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

