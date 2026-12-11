//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_user_run.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_run_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserRunList {
  /// Returns a new [AdminUserRunList] instance.
  AdminUserRunList({

    required  this.items,

    required  this.total,

    required  this.hasMore,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserRun> items;



  @JsonKey(
    
    name: r'total',
    required: true,
    includeIfNull: false,
  )


  final int total;



  @JsonKey(
    
    name: r'has_more',
    required: true,
    includeIfNull: false,
  )


  final bool hasMore;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserRunList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode;

  factory AdminUserRunList.fromJson(Map<String, dynamic> json) => _$AdminUserRunListFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserRunListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

