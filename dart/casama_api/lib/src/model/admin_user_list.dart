//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_user_list_facets.dart';
import 'package:casama_api/src/model/admin_user_list_counts.dart';
import 'package:casama_api/src/model/admin_user.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserList {
  /// Returns a new [AdminUserList] instance.
  AdminUserList({

    required  this.items,

     this.total,

     this.hasMore,

     this.counts,

     this.facets,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUser> items;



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


  final AdminUserListCounts? counts;



  @JsonKey(
    
    name: r'facets',
    required: false,
    includeIfNull: false,
  )


  final AdminUserListFacets? facets;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.counts == counts &&
      other.facets == facets;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        counts.hashCode +
        facets.hashCode;

  factory AdminUserList.fromJson(Map<String, dynamic> json) => _$AdminUserListFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

