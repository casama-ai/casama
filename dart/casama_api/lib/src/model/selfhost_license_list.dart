//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/selfhost_license_list_counts.dart';
import 'package:casama_api/src/model/selfhost_license_row.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'selfhost_license_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SelfhostLicenseList {
  /// Returns a new [SelfhostLicenseList] instance.
  SelfhostLicenseList({

    required  this.items,

     this.total,

     this.hasMore,

     this.counts,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<SelfhostLicenseRow> items;



  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'has_more',
    required: false,
    includeIfNull: false,
  )


  final bool? hasMore;



  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final SelfhostLicenseListCounts? counts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SelfhostLicenseList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.counts == counts;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        counts.hashCode;

  factory SelfhostLicenseList.fromJson(Map<String, dynamic> json) => _$SelfhostLicenseListFromJson(json);

  Map<String, dynamic> toJson() => _$SelfhostLicenseListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

