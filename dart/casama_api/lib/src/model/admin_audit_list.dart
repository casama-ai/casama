//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_audit_entry.dart';
import 'package:casama_api/src/model/admin_audit_list_counts.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_audit_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminAuditList {
  /// Returns a new [AdminAuditList] instance.
  AdminAuditList({

    required  this.items,

    required  this.total,

    required  this.hasMore,

    required  this.counts,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminAuditEntry> items;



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



  @JsonKey(
    
    name: r'counts',
    required: true,
    includeIfNull: false,
  )


  final AdminAuditListCounts counts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminAuditList &&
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

  factory AdminAuditList.fromJson(Map<String, dynamic> json) => _$AdminAuditListFromJson(json);

  Map<String, dynamic> toJson() => _$AdminAuditListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

