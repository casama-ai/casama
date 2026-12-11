//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_failed_run_code.dart';
import 'package:casama_api/src/model/admin_failed_run.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_failed_run_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminFailedRunList {
  /// Returns a new [AdminFailedRunList] instance.
  AdminFailedRunList({

    required  this.items,

     this.total,

     this.hasMore,

     this.byCode,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminFailedRun> items;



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
    
    name: r'by_code',
    required: false,
    includeIfNull: false,
  )


  final List<AdminFailedRunCode>? byCode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminFailedRunList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.byCode == byCode;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        byCode.hashCode;

  factory AdminFailedRunList.fromJson(Map<String, dynamic> json) => _$AdminFailedRunListFromJson(json);

  Map<String, dynamic> toJson() => _$AdminFailedRunListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

