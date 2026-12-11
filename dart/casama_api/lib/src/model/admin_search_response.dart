//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_search_hit.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_search_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminSearchResponse {
  /// Returns a new [AdminSearchResponse] instance.
  AdminSearchResponse({

    required  this.items,

     this.more,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminSearchHit> items;



  @JsonKey(
    
    name: r'more',
    required: false,
    includeIfNull: false,
  )


  final Map<String, bool>? more;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminSearchResponse &&
      other.items == items &&
      other.more == more;

    @override
    int get hashCode =>
        items.hashCode +
        more.hashCode;

  factory AdminSearchResponse.fromJson(Map<String, dynamic> json) => _$AdminSearchResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AdminSearchResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

