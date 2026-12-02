//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_org.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgList {
  /// Returns a new [AdminOrgList] instance.
  AdminOrgList({

    required  this.items,

     this.total,

     this.hasMore,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminOrg> items;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode;

  factory AdminOrgList.fromJson(Map<String, dynamic> json) => _$AdminOrgListFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

