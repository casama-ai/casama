//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgListCounts {
  /// Returns a new [AdminOrgListCounts] instance.
  AdminOrgListCounts({

    required  this.all,

    required  this.quotas,

    required  this.nearCap,

    required  this.suspended,
  });

  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;



  @JsonKey(
    
    name: r'quotas',
    required: true,
    includeIfNull: false,
  )


  final int quotas;



  @JsonKey(
    
    name: r'near_cap',
    required: true,
    includeIfNull: false,
  )


  final int nearCap;



  @JsonKey(
    
    name: r'suspended',
    required: true,
    includeIfNull: false,
  )


  final int suspended;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgListCounts &&
      other.all == all &&
      other.quotas == quotas &&
      other.nearCap == nearCap &&
      other.suspended == suspended;

    @override
    int get hashCode =>
        all.hashCode +
        quotas.hashCode +
        nearCap.hashCode +
        suspended.hashCode;

  factory AdminOrgListCounts.fromJson(Map<String, dynamic> json) => _$AdminOrgListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

