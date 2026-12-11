//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_audit_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminAuditListCounts {
  /// Returns a new [AdminAuditListCounts] instance.
  AdminAuditListCounts({

    required  this.owner,

    required  this.agent,

    required  this.refused,
  });

  @JsonKey(
    
    name: r'owner',
    required: true,
    includeIfNull: false,
  )


  final int owner;



  @JsonKey(
    
    name: r'agent',
    required: true,
    includeIfNull: false,
  )


  final int agent;



  @JsonKey(
    
    name: r'refused',
    required: true,
    includeIfNull: false,
  )


  final int refused;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminAuditListCounts &&
      other.owner == owner &&
      other.agent == agent &&
      other.refused == refused;

    @override
    int get hashCode =>
        owner.hashCode +
        agent.hashCode +
        refused.hashCode;

  factory AdminAuditListCounts.fromJson(Map<String, dynamic> json) => _$AdminAuditListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminAuditListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

