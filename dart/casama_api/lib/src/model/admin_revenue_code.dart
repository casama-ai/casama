//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_code.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenueCode {
  /// Returns a new [AdminRevenueCode] instance.
  AdminRevenueCode({

    required  this.code,

    required  this.charges,

    required  this.redeemers,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.discountUsd,

    required  this.retained,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'charges',
    required: true,
    includeIfNull: false,
  )


  final int charges;



      /// Workspaces that paid with it
  @JsonKey(
    
    name: r'redeemers',
    required: true,
    includeIfNull: false,
  )


  final int redeemers;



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



      /// List price minus what was charged; null when no list price is known
  @JsonKey(
    
    name: r'discount_usd',
    required: true,
    includeIfNull: true,
  )


  final num? discountUsd;



      /// Redeemers on a live paid plan now
  @JsonKey(
    
    name: r'retained',
    required: true,
    includeIfNull: false,
  )


  final int retained;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenueCode &&
      other.code == code &&
      other.charges == charges &&
      other.redeemers == redeemers &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.discountUsd == discountUsd &&
      other.retained == retained;

    @override
    int get hashCode =>
        code.hashCode +
        charges.hashCode +
        redeemers.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        (discountUsd == null ? 0 : discountUsd.hashCode) +
        retained.hashCode;

  factory AdminRevenueCode.fromJson(Map<String, dynamic> json) => _$AdminRevenueCodeFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueCodeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

