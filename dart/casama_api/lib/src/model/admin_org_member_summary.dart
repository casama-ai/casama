//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_member_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgMemberSummary {
  /// Returns a new [AdminOrgMemberSummary] instance.
  AdminOrgMemberSummary({

    required  this.userId,

    required  this.email,

    required  this.displayName,

    required  this.role,

    required  this.lastActiveAt,

     this.joinedAt,
  });

  @JsonKey(
    
    name: r'user_id',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: true,
  )


  final String? email;



  @JsonKey(
    
    name: r'display_name',
    required: true,
    includeIfNull: true,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  )


  final String role;



  @JsonKey(
    
    name: r'last_active_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastActiveAt;



  @JsonKey(
    
    name: r'joined_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? joinedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgMemberSummary &&
      other.userId == userId &&
      other.email == email &&
      other.displayName == displayName &&
      other.role == role &&
      other.lastActiveAt == lastActiveAt &&
      other.joinedAt == joinedAt;

    @override
    int get hashCode =>
        userId.hashCode +
        (email == null ? 0 : email.hashCode) +
        (displayName == null ? 0 : displayName.hashCode) +
        role.hashCode +
        (lastActiveAt == null ? 0 : lastActiveAt.hashCode) +
        (joinedAt == null ? 0 : joinedAt.hashCode);

  factory AdminOrgMemberSummary.fromJson(Map<String, dynamic> json) => _$AdminOrgMemberSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgMemberSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

