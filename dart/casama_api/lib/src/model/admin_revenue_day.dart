//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_day.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenueDay {
  /// Returns a new [AdminRevenueDay] instance.
  AdminRevenueDay({

    required  this.date,

    required  this.mrrUsd,

    required  this.subscribers,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.refundedUsd,
  });

  @JsonKey(
    
    name: r'date',
    required: true,
    includeIfNull: false,
  )


  final String date;



      /// Estimated from plan start and end
  @JsonKey(
    
    name: r'mrr_usd',
    required: true,
    includeIfNull: false,
  )


  final num mrrUsd;



  @JsonKey(
    
    name: r'subscribers',
    required: true,
    includeIfNull: false,
  )


  final int subscribers;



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
    
    name: r'refunded_usd',
    required: true,
    includeIfNull: false,
  )


  final num refundedUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenueDay &&
      other.date == date &&
      other.mrrUsd == mrrUsd &&
      other.subscribers == subscribers &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.refundedUsd == refundedUsd;

    @override
    int get hashCode =>
        date.hashCode +
        mrrUsd.hashCode +
        subscribers.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        refundedUsd.hashCode;

  factory AdminRevenueDay.fromJson(Map<String, dynamic> json) => _$AdminRevenueDayFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueDayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

