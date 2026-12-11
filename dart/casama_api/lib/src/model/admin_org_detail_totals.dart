//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_detail_totals.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgDetailTotals {
  /// Returns a new [AdminOrgDetailTotals] instance.
  AdminOrgDetailTotals({

    required  this.members,

    required  this.bots,

    required  this.domains,

    required  this.mailAddresses,

    required  this.comps,

    required  this.abuseEvents,

    required  this.channels,

    required  this.computers,
  });

  @JsonKey(
    
    name: r'members',
    required: true,
    includeIfNull: false,
  )


  final int members;



  @JsonKey(
    
    name: r'bots',
    required: true,
    includeIfNull: false,
  )


  final int bots;



  @JsonKey(
    
    name: r'domains',
    required: true,
    includeIfNull: false,
  )


  final int domains;



  @JsonKey(
    
    name: r'mail_addresses',
    required: true,
    includeIfNull: false,
  )


  final int mailAddresses;



  @JsonKey(
    
    name: r'comps',
    required: true,
    includeIfNull: false,
  )


  final int comps;



  @JsonKey(
    
    name: r'abuse_events',
    required: true,
    includeIfNull: false,
  )


  final int abuseEvents;



  @JsonKey(
    
    name: r'channels',
    required: true,
    includeIfNull: false,
  )


  final int channels;



  @JsonKey(
    
    name: r'computers',
    required: true,
    includeIfNull: false,
  )


  final int computers;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgDetailTotals &&
      other.members == members &&
      other.bots == bots &&
      other.domains == domains &&
      other.mailAddresses == mailAddresses &&
      other.comps == comps &&
      other.abuseEvents == abuseEvents &&
      other.channels == channels &&
      other.computers == computers;

    @override
    int get hashCode =>
        members.hashCode +
        bots.hashCode +
        domains.hashCode +
        mailAddresses.hashCode +
        comps.hashCode +
        abuseEvents.hashCode +
        channels.hashCode +
        computers.hashCode;

  factory AdminOrgDetailTotals.fromJson(Map<String, dynamic> json) => _$AdminOrgDetailTotalsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgDetailTotalsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

