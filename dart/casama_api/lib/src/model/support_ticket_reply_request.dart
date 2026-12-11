//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_reply_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketReplyRequest {
  /// Returns a new [SupportTicketReplyRequest] instance.
  SupportTicketReplyRequest({

    required  this.body,

     this.sendEmail = true,

     this.close = false,
  });

  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    defaultValue: true,
    name: r'send_email',
    required: false,
    includeIfNull: false,
  )


  final bool? sendEmail;



  @JsonKey(
    defaultValue: false,
    name: r'close',
    required: false,
    includeIfNull: false,
  )


  final bool? close;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketReplyRequest &&
      other.body == body &&
      other.sendEmail == sendEmail &&
      other.close == close;

    @override
    int get hashCode =>
        body.hashCode +
        sendEmail.hashCode +
        close.hashCode;

  factory SupportTicketReplyRequest.fromJson(Map<String, dynamic> json) => _$SupportTicketReplyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketReplyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

