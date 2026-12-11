//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_growth_platform.dart';
import 'package:casama_api/src/model/admin_growth_unserved_language.dart';
import 'package:casama_api/src/model/admin_growth_money.dart';
import 'package:casama_api/src/model/admin_growth_language.dart';
import 'package:casama_api/src/model/admin_growth_first_steps.dart';
import 'package:casama_api/src/model/admin_growth_chat_availability.dart';
import 'package:casama_api/src/model/admin_growth_day.dart';
import 'package:casama_api/src/model/admin_growth_failure.dart';
import 'package:casama_api/src/model/admin_growth_source.dart';
import 'package:casama_api/src/model/admin_growth_conversion.dart';
import 'package:casama_api/src/model/admin_growth_cohort.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowth {
  /// Returns a new [AdminGrowth] instance.
  AdminGrowth({

    required  this.days,

    required  this.from,

    required  this.to,

    required  this.people,

    required  this.team,

    required  this.newPeople,

    required  this.active1d,

    required  this.active7d,

    required  this.active30d,

    required  this.openedApp7d,

     this.activeInRange,

    required  this.byDay,

    required  this.firstSteps,

    required  this.comingBack,

    required  this.money,

    required  this.failures,

     this.failuresOther,

     this.byPlatform,

     this.byPlatformOther,

     this.bySource,

     this.bySourceOther,

     this.byLanguage,

     this.unservedLanguages,

     this.chatAvailability,

     this.conversion,
  });

  @JsonKey(
    
    name: r'days',
    required: true,
    includeIfNull: false,
  )


  final int days;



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
    
    name: r'people',
    required: true,
    includeIfNull: false,
  )


  final int people;



  @JsonKey(
    
    name: r'team',
    required: true,
    includeIfNull: false,
  )


  final int team;



  @JsonKey(
    
    name: r'new_people',
    required: true,
    includeIfNull: false,
  )


  final int newPeople;



  @JsonKey(
    
    name: r'active_1d',
    required: true,
    includeIfNull: false,
  )


  final int active1d;



  @JsonKey(
    
    name: r'active_7d',
    required: true,
    includeIfNull: false,
  )


  final int active7d;



  @JsonKey(
    
    name: r'active_30d',
    required: true,
    includeIfNull: false,
  )


  final int active30d;



  @JsonKey(
    
    name: r'opened_app_7d',
    required: true,
    includeIfNull: false,
  )


  final int openedApp7d;



  @JsonKey(
    
    name: r'active_in_range',
    required: false,
    includeIfNull: false,
  )


  final int? activeInRange;



  @JsonKey(
    
    name: r'by_day',
    required: true,
    includeIfNull: false,
  )


  final List<AdminGrowthDay> byDay;



  @JsonKey(
    
    name: r'first_steps',
    required: true,
    includeIfNull: false,
  )


  final AdminGrowthFirstSteps firstSteps;



  @JsonKey(
    
    name: r'coming_back',
    required: true,
    includeIfNull: false,
  )


  final List<AdminGrowthCohort> comingBack;



  @JsonKey(
    
    name: r'money',
    required: true,
    includeIfNull: false,
  )


  final AdminGrowthMoney money;



  @JsonKey(
    
    name: r'failures',
    required: true,
    includeIfNull: false,
  )


  final List<AdminGrowthFailure> failures;



  @JsonKey(
    
    name: r'failures_other',
    required: false,
    includeIfNull: false,
  )


  final int? failuresOther;



  @JsonKey(
    
    name: r'by_platform',
    required: false,
    includeIfNull: false,
  )


  final List<AdminGrowthPlatform>? byPlatform;



  @JsonKey(
    
    name: r'by_platform_other',
    required: false,
    includeIfNull: false,
  )


  final int? byPlatformOther;



  @JsonKey(
    
    name: r'by_source',
    required: false,
    includeIfNull: false,
  )


  final List<AdminGrowthSource>? bySource;



  @JsonKey(
    
    name: r'by_source_other',
    required: false,
    includeIfNull: false,
  )


  final int? bySourceOther;



  @JsonKey(
    
    name: r'by_language',
    required: false,
    includeIfNull: false,
  )


  final List<AdminGrowthLanguage>? byLanguage;



  @JsonKey(
    
    name: r'unserved_languages',
    required: false,
    includeIfNull: false,
  )


  final List<AdminGrowthUnservedLanguage>? unservedLanguages;



  @JsonKey(
    
    name: r'chat_availability',
    required: false,
    includeIfNull: false,
  )


  final AdminGrowthChatAvailability? chatAvailability;



  @JsonKey(
    
    name: r'conversion',
    required: false,
    includeIfNull: false,
  )


  final AdminGrowthConversion? conversion;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowth &&
      other.days == days &&
      other.from == from &&
      other.to == to &&
      other.people == people &&
      other.team == team &&
      other.newPeople == newPeople &&
      other.active1d == active1d &&
      other.active7d == active7d &&
      other.active30d == active30d &&
      other.openedApp7d == openedApp7d &&
      other.activeInRange == activeInRange &&
      other.byDay == byDay &&
      other.firstSteps == firstSteps &&
      other.comingBack == comingBack &&
      other.money == money &&
      other.failures == failures &&
      other.failuresOther == failuresOther &&
      other.byPlatform == byPlatform &&
      other.byPlatformOther == byPlatformOther &&
      other.bySource == bySource &&
      other.bySourceOther == bySourceOther &&
      other.byLanguage == byLanguage &&
      other.unservedLanguages == unservedLanguages &&
      other.chatAvailability == chatAvailability &&
      other.conversion == conversion;

    @override
    int get hashCode =>
        days.hashCode +
        from.hashCode +
        to.hashCode +
        people.hashCode +
        team.hashCode +
        newPeople.hashCode +
        active1d.hashCode +
        active7d.hashCode +
        active30d.hashCode +
        openedApp7d.hashCode +
        activeInRange.hashCode +
        byDay.hashCode +
        firstSteps.hashCode +
        comingBack.hashCode +
        money.hashCode +
        failures.hashCode +
        failuresOther.hashCode +
        byPlatform.hashCode +
        byPlatformOther.hashCode +
        bySource.hashCode +
        bySourceOther.hashCode +
        byLanguage.hashCode +
        unservedLanguages.hashCode +
        chatAvailability.hashCode +
        conversion.hashCode;

  factory AdminGrowth.fromJson(Map<String, dynamic> json) => _$AdminGrowthFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

