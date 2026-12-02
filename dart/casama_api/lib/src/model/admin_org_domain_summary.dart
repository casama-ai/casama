//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_domain_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgDomainSummary {
  /// Returns a new [AdminOrgDomainSummary] instance.
  AdminOrgDomainSummary({

    required  this.id,

    required  this.name,

    required  this.status,

    required  this.suspended,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'suspended',
    required: true,
    includeIfNull: false,
  )


  final bool suspended;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgDomainSummary &&
      other.id == id &&
      other.name == name &&
      other.status == status &&
      other.suspended == suspended;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        status.hashCode +
        suspended.hashCode;

  factory AdminOrgDomainSummary.fromJson(Map<String, dynamic> json) => _$AdminOrgDomainSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgDomainSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

