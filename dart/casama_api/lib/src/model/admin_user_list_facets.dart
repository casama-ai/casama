//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_user_list_facets_platforms_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_list_facets.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserListFacets {
  /// Returns a new [AdminUserListFacets] instance.
  AdminUserListFacets({

    required  this.platforms,

    required  this.sources,

    required  this.countries,
  });

  @JsonKey(
    
    name: r'platforms',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserListFacetsPlatformsInner> platforms;



  @JsonKey(
    
    name: r'sources',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserListFacetsPlatformsInner> sources;



  @JsonKey(
    
    name: r'countries',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserListFacetsPlatformsInner> countries;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserListFacets &&
      other.platforms == platforms &&
      other.sources == sources &&
      other.countries == countries;

    @override
    int get hashCode =>
        platforms.hashCode +
        sources.hashCode +
        countries.hashCode;

  factory AdminUserListFacets.fromJson(Map<String, dynamic> json) => _$AdminUserListFacetsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserListFacetsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

