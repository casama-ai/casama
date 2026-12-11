//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_plan.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenuePlan {
  /// Returns a new [AdminRevenuePlan] instance.
  AdminRevenuePlan({

    required  this.planCode,

    required  this.name,

    required  this.subscribers,

    required  this.mrrUsd,

    required  this.charges,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.previousGrossUsd,
  });

  @JsonKey(
    
    name: r'plan_code',
    required: true,
    includeIfNull: false,
  )


  final String planCode;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'subscribers',
    required: true,
    includeIfNull: false,
  )


  final int subscribers;



  @JsonKey(
    
    name: r'mrr_usd',
    required: true,
    includeIfNull: false,
  )


  final num mrrUsd;



  @JsonKey(
    
    name: r'charges',
    required: true,
    includeIfNull: false,
  )


  final int charges;



  @JsonKey(
    
    name: r'gross_usd',
    required: true,
    includeIfNull: false,
  )


  final num grossUsd;



  @JsonKey(
    
    name: r'net_usd',
    required: true,
    includeIfNull: false,
  )


  final num netUsd;



  @JsonKey(
    
    name: r'previous_gross_usd',
    required: true,
    includeIfNull: false,
  )


  final num previousGrossUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenuePlan &&
      other.planCode == planCode &&
      other.name == name &&
      other.subscribers == subscribers &&
      other.mrrUsd == mrrUsd &&
      other.charges == charges &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.previousGrossUsd == previousGrossUsd;

    @override
    int get hashCode =>
        planCode.hashCode +
        name.hashCode +
        subscribers.hashCode +
        mrrUsd.hashCode +
        charges.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        previousGrossUsd.hashCode;

  factory AdminRevenuePlan.fromJson(Map<String, dynamic> json) => _$AdminRevenuePlanFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenuePlanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

