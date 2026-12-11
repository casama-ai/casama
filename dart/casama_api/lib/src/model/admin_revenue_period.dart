//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_period.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenuePeriod {
  /// Returns a new [AdminRevenuePeriod] instance.
  AdminRevenuePeriod({

    required  this.charges,

    required  this.grossUsd,

    required  this.netUsd,

    required  this.refundedUsd,

    required  this.refunds,

    required  this.unpricedCharges,

    required  this.payingUsers,

    required  this.arpuUsd,

    required  this.newSubscribers,

    required  this.reactivated,

    required  this.churned,

    required  this.trialsStarted,

    required  this.trialsConverted,

    required  this.mrrEndUsd,
  });

  @JsonKey(
    
    name: r'charges',
    required: true,
    includeIfNull: false,
  )


  final int charges;



      /// Charged, refunds taken off
  @JsonKey(
    
    name: r'gross_usd',
    required: true,
    includeIfNull: false,
  )


  final num grossUsd;



      /// After tax and store fees, refunds taken off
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



      /// Charges in the period refunded in part or whole
  @JsonKey(
    
    name: r'refunds',
    required: true,
    includeIfNull: false,
  )


  final int refunds;



      /// Charges whose net isn't known yet
  @JsonKey(
    
    name: r'unpriced_charges',
    required: true,
    includeIfNull: false,
  )


  final int unpricedCharges;



      /// Workspace owners with a paid charge
  @JsonKey(
    
    name: r'paying_users',
    required: true,
    includeIfNull: false,
  )


  final int payingUsers;



      /// gross_usd per paying user
  @JsonKey(
    
    name: r'arpu_usd',
    required: true,
    includeIfNull: true,
  )


  final num? arpuUsd;



      /// First paid subscription
  @JsonKey(
    
    name: r'new_subscribers',
    required: true,
    includeIfNull: false,
  )


  final int newSubscribers;



      /// Paid again after an earlier plan ended
  @JsonKey(
    
    name: r'reactivated',
    required: true,
    includeIfNull: false,
  )


  final int reactivated;



      /// Paid subscriptions that ended
  @JsonKey(
    
    name: r'churned',
    required: true,
    includeIfNull: false,
  )


  final int churned;



  @JsonKey(
    
    name: r'trials_started',
    required: true,
    includeIfNull: false,
  )


  final int trialsStarted;



      /// Of trials_started, people who have paid since
  @JsonKey(
    
    name: r'trials_converted',
    required: true,
    includeIfNull: false,
  )


  final int trialsConverted;



      /// MRR at the end of the period (estimated)
  @JsonKey(
    
    name: r'mrr_end_usd',
    required: true,
    includeIfNull: false,
  )


  final num mrrEndUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenuePeriod &&
      other.charges == charges &&
      other.grossUsd == grossUsd &&
      other.netUsd == netUsd &&
      other.refundedUsd == refundedUsd &&
      other.refunds == refunds &&
      other.unpricedCharges == unpricedCharges &&
      other.payingUsers == payingUsers &&
      other.arpuUsd == arpuUsd &&
      other.newSubscribers == newSubscribers &&
      other.reactivated == reactivated &&
      other.churned == churned &&
      other.trialsStarted == trialsStarted &&
      other.trialsConverted == trialsConverted &&
      other.mrrEndUsd == mrrEndUsd;

    @override
    int get hashCode =>
        charges.hashCode +
        grossUsd.hashCode +
        netUsd.hashCode +
        refundedUsd.hashCode +
        refunds.hashCode +
        unpricedCharges.hashCode +
        payingUsers.hashCode +
        (arpuUsd == null ? 0 : arpuUsd.hashCode) +
        newSubscribers.hashCode +
        reactivated.hashCode +
        churned.hashCode +
        trialsStarted.hashCode +
        trialsConverted.hashCode +
        mrrEndUsd.hashCode;

  factory AdminRevenuePeriod.fromJson(Map<String, dynamic> json) => _$AdminRevenuePeriodFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenuePeriodToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

