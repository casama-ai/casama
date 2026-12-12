//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'email_ticket.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EmailTicket {
  /// Returns a new [EmailTicket] instance.
  EmailTicket({

    required  this.ticket,

    required  this.expiresAt,
  });

  @JsonKey(
    
    name: r'ticket',
    required: true,
    includeIfNull: false,
  )


  final String ticket;



  @JsonKey(
    
    name: r'expires_at',
    required: true,
    includeIfNull: false,
  )


  final String expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EmailTicket &&
      other.ticket == ticket &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        ticket.hashCode +
        expiresAt.hashCode;

  factory EmailTicket.fromJson(Map<String, dynamic> json) => _$EmailTicketFromJson(json);

  Map<String, dynamic> toJson() => _$EmailTicketToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

