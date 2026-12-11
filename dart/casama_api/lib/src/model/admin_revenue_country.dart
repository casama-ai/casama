//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_country.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenueCountry {
  /// Returns a new [AdminRevenueCountry] instance.
  AdminRevenueCountry({

    required  this.country,

    required  this.payingUsers,

    required  this.charges,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.previousGrossUsd,
  });

      /// ISO code, or 'unknown'
  @JsonKey(
    
    name: r'country',
    required: true,
    includeIfNull: false,
  )


  final String country;



  @JsonKey(
    
    name: r'paying_users',
    required: true,
    includeIfNull: false,
  )


  final int payingUsers;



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
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenueCountry &&
      other.country == country &&
      other.payingUsers == payingUsers &&
      other.charges == charges &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.previousGrossUsd == previousGrossUsd;

    @override
    int get hashCode =>
        country.hashCode +
        payingUsers.hashCode +
        charges.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        previousGrossUsd.hashCode;

  factory AdminRevenueCountry.fromJson(Map<String, dynamic> json) => _$AdminRevenueCountryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueCountryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

