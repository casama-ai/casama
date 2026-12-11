//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_audit_entry.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminAuditEntry {
  /// Returns a new [AdminAuditEntry] instance.
  AdminAuditEntry({

    required  this.id,

    required  this.at,

    required  this.actorId,

    required  this.actorEmail,

    required  this.kind,

    required  this.method,

    required  this.route,

    required  this.operation,

    required  this.targetType,

    required  this.targetId,

    required  this.summary,

    required  this.status,

    required  this.details,

    required  this.ipCountry,

    required  this.userAgent,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'actor_id',
    required: true,
    includeIfNull: true,
  )


  final String? actorId;



  @JsonKey(
    
    name: r'actor_email',
    required: true,
    includeIfNull: true,
  )


  final String? actorEmail;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'method',
    required: true,
    includeIfNull: false,
  )


  final String method;



  @JsonKey(
    
    name: r'route',
    required: true,
    includeIfNull: false,
  )


  final String route;



  @JsonKey(
    
    name: r'operation',
    required: true,
    includeIfNull: false,
  )


  final String operation;



  @JsonKey(
    
    name: r'target_type',
    required: true,
    includeIfNull: true,
  )


  final String? targetType;



  @JsonKey(
    
    name: r'target_id',
    required: true,
    includeIfNull: true,
  )


  final String? targetId;



  @JsonKey(
    
    name: r'summary',
    required: true,
    includeIfNull: false,
  )


  final String summary;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final int status;



  @JsonKey(
    
    name: r'details',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object?> details;



  @JsonKey(
    
    name: r'ip_country',
    required: true,
    includeIfNull: true,
  )


  final String? ipCountry;



  @JsonKey(
    
    name: r'user_agent',
    required: true,
    includeIfNull: true,
  )


  final String? userAgent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminAuditEntry &&
      other.id == id &&
      other.at == at &&
      other.actorId == actorId &&
      other.actorEmail == actorEmail &&
      other.kind == kind &&
      other.method == method &&
      other.route == route &&
      other.operation == operation &&
      other.targetType == targetType &&
      other.targetId == targetId &&
      other.summary == summary &&
      other.status == status &&
      other.details == details &&
      other.ipCountry == ipCountry &&
      other.userAgent == userAgent;

    @override
    int get hashCode =>
        id.hashCode +
        at.hashCode +
        (actorId == null ? 0 : actorId.hashCode) +
        (actorEmail == null ? 0 : actorEmail.hashCode) +
        kind.hashCode +
        method.hashCode +
        route.hashCode +
        operation.hashCode +
        (targetType == null ? 0 : targetType.hashCode) +
        (targetId == null ? 0 : targetId.hashCode) +
        summary.hashCode +
        status.hashCode +
        details.hashCode +
        (ipCountry == null ? 0 : ipCountry.hashCode) +
        (userAgent == null ? 0 : userAgent.hashCode);

  factory AdminAuditEntry.fromJson(Map<String, dynamic> json) => _$AdminAuditEntryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminAuditEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

