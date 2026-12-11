//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_source.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenueSource {
  /// Returns a new [AdminRevenueSource] instance.
  AdminRevenueSource({

    required  this.source_,

    required  this.refundedUsd,

    required  this.charges,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.previousGrossUsd,
  });

  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: false,
  )


  final String source_;



  @JsonKey(
    
    name: r'refunded_usd',
    required: true,
    includeIfNull: false,
  )


  final num refundedUsd;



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
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenueSource &&
      other.source_ == source_ &&
      other.refundedUsd == refundedUsd &&
      other.charges == charges &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.previousGrossUsd == previousGrossUsd;

    @override
    int get hashCode =>
        source_.hashCode +
        refundedUsd.hashCode +
        charges.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        previousGrossUsd.hashCode;

  factory AdminRevenueSource.fromJson(Map<String, dynamic> json) => _$AdminRevenueSourceFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueSourceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

