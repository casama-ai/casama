//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_growth_connection_failure.dart';
import 'package:casama_api/src/model/admin_growth_paywall_source.dart';
import 'package:casama_api/src/model/admin_growth_paywall_other.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth_conversion.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowthConversion {
  /// Returns a new [AdminGrowthConversion] instance.
  AdminGrowthConversion({

    required  this.hitLimit,

    required  this.sawPaywall,

    required  this.selectedPlan,

    required  this.startedCheckout,

    required  this.startedTrial,

    required  this.paid,

     this.settledPaidUsers,

     this.settledConversionRate,

     this.trialSurvivalRate,

     this.dailyRefillUsers,

    required  this.bySource,

    required  this.connectionFailures,

     this.bySourceOther,

     this.connectionFailuresOther,
  });

  @JsonKey(
    
    name: r'hit_limit',
    required: true,
    includeIfNull: false,
  )


  final int hitLimit;



  @JsonKey(
    
    name: r'saw_paywall',
    required: true,
    includeIfNull: false,
  )


  final int sawPaywall;



  @JsonKey(
    
    name: r'selected_plan',
    required: true,
    includeIfNull: false,
  )


  final int selectedPlan;



  @JsonKey(
    
    name: r'started_checkout',
    required: true,
    includeIfNull: false,
  )


  final int startedCheckout;



  @JsonKey(
    
    name: r'started_trial',
    required: true,
    includeIfNull: false,
  )


  final int startedTrial;



  @JsonKey(
    
    name: r'paid',
    required: true,
    includeIfNull: false,
  )


  final int paid;



  @JsonKey(
    
    name: r'settled_paid_users',
    required: false,
    includeIfNull: false,
  )


  final int? settledPaidUsers;



  @JsonKey(
    
    name: r'settled_conversion_rate',
    required: false,
    includeIfNull: false,
  )


  final num? settledConversionRate;



  @JsonKey(
    
    name: r'trial_survival_rate',
    required: false,
    includeIfNull: false,
  )


  final num? trialSurvivalRate;



  @JsonKey(
    
    name: r'daily_refill_users',
    required: false,
    includeIfNull: false,
  )


  final int? dailyRefillUsers;



  @JsonKey(
    
    name: r'by_source',
    required: true,
    includeIfNull: false,
  )


  final List<AdminGrowthPaywallSource> bySource;



  @JsonKey(
    
    name: r'connection_failures',
    required: true,
    includeIfNull: false,
  )


  final List<AdminGrowthConnectionFailure> connectionFailures;



  @JsonKey(
    
    name: r'by_source_other',
    required: false,
    includeIfNull: false,
  )


  final AdminGrowthPaywallOther? bySourceOther;



  @JsonKey(
    
    name: r'connection_failures_other',
    required: false,
    includeIfNull: false,
  )


  final int? connectionFailuresOther;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowthConversion &&
      other.hitLimit == hitLimit &&
      other.sawPaywall == sawPaywall &&
      other.selectedPlan == selectedPlan &&
      other.startedCheckout == startedCheckout &&
      other.startedTrial == startedTrial &&
      other.paid == paid &&
      other.settledPaidUsers == settledPaidUsers &&
      other.settledConversionRate == settledConversionRate &&
      other.trialSurvivalRate == trialSurvivalRate &&
      other.dailyRefillUsers == dailyRefillUsers &&
      other.bySource == bySource &&
      other.connectionFailures == connectionFailures &&
      other.bySourceOther == bySourceOther &&
      other.connectionFailuresOther == connectionFailuresOther;

    @override
    int get hashCode =>
        hitLimit.hashCode +
        sawPaywall.hashCode +
        selectedPlan.hashCode +
        startedCheckout.hashCode +
        startedTrial.hashCode +
        paid.hashCode +
        settledPaidUsers.hashCode +
        (settledConversionRate == null ? 0 : settledConversionRate.hashCode) +
        (trialSurvivalRate == null ? 0 : trialSurvivalRate.hashCode) +
        dailyRefillUsers.hashCode +
        bySource.hashCode +
        connectionFailures.hashCode +
        bySourceOther.hashCode +
        connectionFailuresOther.hashCode;

  factory AdminGrowthConversion.fromJson(Map<String, dynamic> json) => _$AdminGrowthConversionFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthConversionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

