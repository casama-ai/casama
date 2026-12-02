//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_mail_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgMailSummary {
  /// Returns a new [AdminOrgMailSummary] instance.
  AdminOrgMailSummary({

    required  this.id,

    required  this.address,

    required  this.status,

    required  this.autoPaused,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'address',
    required: true,
    includeIfNull: false,
  )


  final String address;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'auto_paused',
    required: true,
    includeIfNull: false,
  )


  final bool autoPaused;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgMailSummary &&
      other.id == id &&
      other.address == address &&
      other.status == status &&
      other.autoPaused == autoPaused;

    @override
    int get hashCode =>
        id.hashCode +
        address.hashCode +
        status.hashCode +
        autoPaused.hashCode;

  factory AdminOrgMailSummary.fromJson(Map<String, dynamic> json) => _$AdminOrgMailSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgMailSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

