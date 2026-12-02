//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_user_journey_event.dart';
import 'package:casama_api/src/model/admin_user_journey_summary_steps.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_journey_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserJourneySummary {
  /// Returns a new [AdminUserJourneySummary] instance.
  AdminUserJourneySummary({

    required  this.id,

    required  this.source_,

    required  this.medium,

    required  this.campaign,

    required  this.country,

    required  this.platform,

    required  this.distribution,

    required  this.appVersion,

    required  this.steps,

    required  this.events,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: true,
  )


  final String? source_;



  @JsonKey(
    
    name: r'medium',
    required: true,
    includeIfNull: true,
  )


  final String? medium;



  @JsonKey(
    
    name: r'campaign',
    required: true,
    includeIfNull: true,
  )


  final String? campaign;



  @JsonKey(
    
    name: r'country',
    required: true,
    includeIfNull: true,
  )


  final String? country;



  @JsonKey(
    
    name: r'platform',
    required: true,
    includeIfNull: true,
  )


  final String? platform;



  @JsonKey(
    
    name: r'distribution',
    required: true,
    includeIfNull: true,
  )


  final String? distribution;



  @JsonKey(
    
    name: r'app_version',
    required: true,
    includeIfNull: true,
  )


  final String? appVersion;



  @JsonKey(
    
    name: r'steps',
    required: true,
    includeIfNull: false,
  )


  final AdminUserJourneySummarySteps steps;



  @JsonKey(
    
    name: r'events',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserJourneyEvent> events;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserJourneySummary &&
      other.id == id &&
      other.source_ == source_ &&
      other.medium == medium &&
      other.campaign == campaign &&
      other.country == country &&
      other.platform == platform &&
      other.distribution == distribution &&
      other.appVersion == appVersion &&
      other.steps == steps &&
      other.events == events;

    @override
    int get hashCode =>
        id.hashCode +
        (source_ == null ? 0 : source_.hashCode) +
        (medium == null ? 0 : medium.hashCode) +
        (campaign == null ? 0 : campaign.hashCode) +
        (country == null ? 0 : country.hashCode) +
        (platform == null ? 0 : platform.hashCode) +
        (distribution == null ? 0 : distribution.hashCode) +
        (appVersion == null ? 0 : appVersion.hashCode) +
        steps.hashCode +
        events.hashCode;

  factory AdminUserJourneySummary.fromJson(Map<String, dynamic> json) => _$AdminUserJourneySummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserJourneySummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

