//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_kind.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenueKind {
  /// Returns a new [AdminRevenueKind] instance.
  AdminRevenueKind({

    required  this.kind,

    required  this.charges,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.previousGrossUsd,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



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
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenueKind &&
      other.kind == kind &&
      other.charges == charges &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.previousGrossUsd == previousGrossUsd;

    @override
    int get hashCode =>
        kind.hashCode +
        charges.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        previousGrossUsd.hashCode;

  factory AdminRevenueKind.fromJson(Map<String, dynamic> json) => _$AdminRevenueKindFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueKindToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

