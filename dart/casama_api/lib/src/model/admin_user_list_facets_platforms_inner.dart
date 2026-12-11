//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_list_facets_platforms_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserListFacetsPlatformsInner {
  /// Returns a new [AdminUserListFacetsPlatformsInner] instance.
  AdminUserListFacetsPlatformsInner({

    required  this.key,

    required  this.count,
  });

  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'count',
    required: true,
    includeIfNull: false,
  )


  final int count;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserListFacetsPlatformsInner &&
      other.key == key &&
      other.count == count;

    @override
    int get hashCode =>
        key.hashCode +
        count.hashCode;

  factory AdminUserListFacetsPlatformsInner.fromJson(Map<String, dynamic> json) => _$AdminUserListFacetsPlatformsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserListFacetsPlatformsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

