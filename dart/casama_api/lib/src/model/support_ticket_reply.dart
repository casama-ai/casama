//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_reply.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketReply {
  /// Returns a new [SupportTicketReply] instance.
  SupportTicketReply({

    required  this.id,

    required  this.body,

    required  this.emailed,

    required  this.authorEmail,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'emailed',
    required: true,
    includeIfNull: false,
  )


  final bool emailed;



  @JsonKey(
    
    name: r'author_email',
    required: true,
    includeIfNull: true,
  )


  final String? authorEmail;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketReply &&
      other.id == id &&
      other.body == body &&
      other.emailed == emailed &&
      other.authorEmail == authorEmail &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        body.hashCode +
        emailed.hashCode +
        (authorEmail == null ? 0 : authorEmail.hashCode) +
        createdAt.hashCode;

  factory SupportTicketReply.fromJson(Map<String, dynamic> json) => _$SupportTicketReplyFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketReplyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

