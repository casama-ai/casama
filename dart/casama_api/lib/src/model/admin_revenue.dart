//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_revenue_period.dart';
import 'package:casama_api/src/model/admin_revenue_source.dart';
import 'package:casama_api/src/model/admin_revenue_kind.dart';
import 'package:casama_api/src/model/admin_revenue_country.dart';
import 'package:casama_api/src/model/admin_revenue_plan.dart';
import 'package:casama_api/src/model/admin_revenue_day.dart';
import 'package:casama_api/src/model/admin_revenue_promotions.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenue {
  /// Returns a new [AdminRevenue] instance.
  AdminRevenue({

    required  this.from,

    required  this.to,

    required  this.days,

    required  this.mrrUsd,

    required  this.arrUsd,

    required  this.payingSubscribers,

    required  this.trialing,

    required  this.compActive,

    required  this.testActive,

    required  this.current,

    required  this.previous,

    required  this.byDay,

    required  this.byPlan,

    required  this.bySource,

    required  this.byKind,

    required  this.byCountry,

    required  this.promotions,
  });

  @JsonKey(
    
    name: r'from',
    required: true,
    includeIfNull: false,
  )


  final String from;



  @JsonKey(
    
    name: r'to',
    required: true,
    includeIfNull: false,
  )


  final String to;



  @JsonKey(
    
    name: r'days',
    required: true,
    includeIfNull: false,
  )


  final int days;



      /// Monthly recurring revenue of live paid plans now
  @JsonKey(
    
    name: r'mrr_usd',
    required: true,
    includeIfNull: false,
  )


  final num mrrUsd;



  @JsonKey(
    
    name: r'arr_usd',
    required: true,
    includeIfNull: false,
  )


  final num arrUsd;



  @JsonKey(
    
    name: r'paying_subscribers',
    required: true,
    includeIfNull: false,
  )


  final int payingSubscribers;



  @JsonKey(
    
    name: r'trialing',
    required: true,
    includeIfNull: false,
  )


  final int trialing;



  @JsonKey(
    
    name: r'comp_active',
    required: true,
    includeIfNull: false,
  )


  final int compActive;



  @JsonKey(
    
    name: r'test_active',
    required: true,
    includeIfNull: false,
  )


  final int testActive;



  @JsonKey(
    
    name: r'current',
    required: true,
    includeIfNull: false,
  )


  final AdminRevenuePeriod current;



  @JsonKey(
    
    name: r'previous',
    required: true,
    includeIfNull: false,
  )


  final AdminRevenuePeriod previous;



  @JsonKey(
    
    name: r'by_day',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenueDay> byDay;



  @JsonKey(
    
    name: r'by_plan',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenuePlan> byPlan;



  @JsonKey(
    
    name: r'by_source',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenueSource> bySource;



  @JsonKey(
    
    name: r'by_kind',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenueKind> byKind;



  @JsonKey(
    
    name: r'by_country',
    required: true,
    includeIfNull: false,
  )


  final List<AdminRevenueCountry> byCountry;



  @JsonKey(
    
    name: r'promotions',
    required: true,
    includeIfNull: false,
  )


  final AdminRevenuePromotions promotions;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenue &&
      other.from == from &&
      other.to == to &&
      other.days == days &&
      other.mrrUsd == mrrUsd &&
      other.arrUsd == arrUsd &&
      other.payingSubscribers == payingSubscribers &&
      other.trialing == trialing &&
      other.compActive == compActive &&
      other.testActive == testActive &&
      other.current == current &&
      other.previous == previous &&
      other.byDay == byDay &&
      other.byPlan == byPlan &&
      other.bySource == bySource &&
      other.byKind == byKind &&
      other.byCountry == byCountry &&
      other.promotions == promotions;

    @override
    int get hashCode =>
        from.hashCode +
        to.hashCode +
        days.hashCode +
        mrrUsd.hashCode +
        arrUsd.hashCode +
        payingSubscribers.hashCode +
        trialing.hashCode +
        compActive.hashCode +
        testActive.hashCode +
        current.hashCode +
        previous.hashCode +
        byDay.hashCode +
        byPlan.hashCode +
        bySource.hashCode +
        byKind.hashCode +
        byCountry.hashCode +
        promotions.hashCode;

  factory AdminRevenue.fromJson(Map<String, dynamic> json) => _$AdminRevenueFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

