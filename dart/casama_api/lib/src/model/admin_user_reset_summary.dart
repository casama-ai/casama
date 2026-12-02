//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_reset_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserResetSummary {
  /// Returns a new [AdminUserResetSummary] instance.
  AdminUserResetSummary({

    required  this.id,

    required  this.orgId,

    required  this.action,

    required  this.createdAt,

    required  this.detail,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'org_id',
    required: true,
    includeIfNull: false,
  )


  final String orgId;



  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: false,
  )


  final String action;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'detail',
    required: true,
    includeIfNull: true,
  )


  final String? detail;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserResetSummary &&
      other.id == id &&
      other.orgId == orgId &&
      other.action == action &&
      other.createdAt == createdAt &&
      other.detail == detail;

    @override
    int get hashCode =>
        id.hashCode +
        orgId.hashCode +
        action.hashCode +
        createdAt.hashCode +
        (detail == null ? 0 : detail.hashCode);

  factory AdminUserResetSummary.fromJson(Map<String, dynamic> json) => _$AdminUserResetSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserResetSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

