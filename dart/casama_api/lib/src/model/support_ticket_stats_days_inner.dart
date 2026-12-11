//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_stats_days_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketStatsDaysInner {
  /// Returns a new [SupportTicketStatsDaysInner] instance.
  SupportTicketStatsDaysInner({

    required  this.day,

    required  this.opened,

    required  this.closed,
  });

  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final String day;



  @JsonKey(
    
    name: r'opened',
    required: true,
    includeIfNull: false,
  )


  final int opened;



  @JsonKey(
    
    name: r'closed',
    required: true,
    includeIfNull: false,
  )


  final int closed;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketStatsDaysInner &&
      other.day == day &&
      other.opened == opened &&
      other.closed == closed;

    @override
    int get hashCode =>
        day.hashCode +
        opened.hashCode +
        closed.hashCode;

  factory SupportTicketStatsDaysInner.fromJson(Map<String, dynamic> json) => _$SupportTicketStatsDaysInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketStatsDaysInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

