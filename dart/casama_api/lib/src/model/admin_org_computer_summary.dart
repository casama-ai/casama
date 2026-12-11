//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_computer_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgComputerSummary {
  /// Returns a new [AdminOrgComputerSummary] instance.
  AdminOrgComputerSummary({

    required  this.id,

    required  this.name,

    required  this.kind,

    required  this.state,

    required  this.lastActiveAt,

    required  this.hours30d,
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
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'state',
    required: true,
    includeIfNull: false,
  )


  final String state;



  @JsonKey(
    
    name: r'last_active_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastActiveAt;



  @JsonKey(
    
    name: r'hours_30d',
    required: true,
    includeIfNull: false,
  )


  final num hours30d;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgComputerSummary &&
      other.id == id &&
      other.name == name &&
      other.kind == kind &&
      other.state == state &&
      other.lastActiveAt == lastActiveAt &&
      other.hours30d == hours30d;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        kind.hashCode +
        state.hashCode +
        (lastActiveAt == null ? 0 : lastActiveAt.hashCode) +
        hours30d.hashCode;

  factory AdminOrgComputerSummary.fromJson(Map<String, dynamic> json) => _$AdminOrgComputerSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgComputerSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

