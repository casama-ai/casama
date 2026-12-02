//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_abuse_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserAbuseSummary {
  /// Returns a new [AdminUserAbuseSummary] instance.
  AdminUserAbuseSummary({

    required  this.id,

    required  this.kind,

    required  this.action,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'action',
    required: true,
    includeIfNull: true,
  )


  final String? action;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserAbuseSummary &&
      other.id == id &&
      other.kind == kind &&
      other.action == action &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        (action == null ? 0 : action.hashCode) +
        createdAt.hashCode;

  factory AdminUserAbuseSummary.fromJson(Map<String, dynamic> json) => _$AdminUserAbuseSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserAbuseSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

