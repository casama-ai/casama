//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_ticket_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserTicketSummary {
  /// Returns a new [AdminUserTicketSummary] instance.
  AdminUserTicketSummary({

    required  this.id,

    required  this.reference,

    required  this.subject,

    required  this.status,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'reference',
    required: true,
    includeIfNull: false,
  )


  final String reference;



  @JsonKey(
    
    name: r'subject',
    required: true,
    includeIfNull: false,
  )


  final String subject;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserTicketSummary &&
      other.id == id &&
      other.reference == reference &&
      other.subject == subject &&
      other.status == status &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        reference.hashCode +
        subject.hashCode +
        status.hashCode +
        createdAt.hashCode;

  factory AdminUserTicketSummary.fromJson(Map<String, dynamic> json) => _$AdminUserTicketSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserTicketSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

