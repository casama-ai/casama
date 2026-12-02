//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_comp_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserCompSummary {
  /// Returns a new [AdminUserCompSummary] instance.
  AdminUserCompSummary({

    required  this.id,

    required  this.orgId,

    required  this.planCode,

    required  this.endsAt,

    required  this.endedAt,

    required  this.note,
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
    
    name: r'plan_code',
    required: true,
    includeIfNull: false,
  )


  final String planCode;



  @JsonKey(
    
    name: r'ends_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime endsAt;



  @JsonKey(
    
    name: r'ended_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? endedAt;



  @JsonKey(
    
    name: r'note',
    required: true,
    includeIfNull: true,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserCompSummary &&
      other.id == id &&
      other.orgId == orgId &&
      other.planCode == planCode &&
      other.endsAt == endsAt &&
      other.endedAt == endedAt &&
      other.note == note;

    @override
    int get hashCode =>
        id.hashCode +
        orgId.hashCode +
        planCode.hashCode +
        endsAt.hashCode +
        (endedAt == null ? 0 : endedAt.hashCode) +
        (note == null ? 0 : note.hashCode);

  factory AdminUserCompSummary.fromJson(Map<String, dynamic> json) => _$AdminUserCompSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserCompSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

