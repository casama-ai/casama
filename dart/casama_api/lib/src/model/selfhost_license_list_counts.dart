//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'selfhost_license_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SelfhostLicenseListCounts {
  /// Returns a new [SelfhostLicenseListCounts] instance.
  SelfhostLicenseListCounts({

    required  this.all,

    required  this.personal,

    required  this.trial,

    required  this.business,

    required  this.revoked,

    required  this.renewalsDue30d,
  });

  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;



  @JsonKey(
    
    name: r'personal',
    required: true,
    includeIfNull: false,
  )


  final int personal;



  @JsonKey(
    
    name: r'trial',
    required: true,
    includeIfNull: false,
  )


  final int trial;



  @JsonKey(
    
    name: r'business',
    required: true,
    includeIfNull: false,
  )


  final int business;



  @JsonKey(
    
    name: r'revoked',
    required: true,
    includeIfNull: false,
  )


  final int revoked;



  @JsonKey(
    
    name: r'renewals_due_30d',
    required: true,
    includeIfNull: false,
  )


  final int renewalsDue30d;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SelfhostLicenseListCounts &&
      other.all == all &&
      other.personal == personal &&
      other.trial == trial &&
      other.business == business &&
      other.revoked == revoked &&
      other.renewalsDue30d == renewalsDue30d;

    @override
    int get hashCode =>
        all.hashCode +
        personal.hashCode +
        trial.hashCode +
        business.hashCode +
        revoked.hashCode +
        renewalsDue30d.hashCode;

  factory SelfhostLicenseListCounts.fromJson(Map<String, dynamic> json) => _$SelfhostLicenseListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$SelfhostLicenseListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

