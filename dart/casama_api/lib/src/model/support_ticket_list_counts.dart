//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketListCounts {
  /// Returns a new [SupportTicketListCounts] instance.
  SupportTicketListCounts({

    required  this.open,

    required  this.closed,

    required  this.all,
  });

  @JsonKey(
    
    name: r'open',
    required: true,
    includeIfNull: false,
  )


  final int open;



  @JsonKey(
    
    name: r'closed',
    required: true,
    includeIfNull: false,
  )


  final int closed;



  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketListCounts &&
      other.open == open &&
      other.closed == closed &&
      other.all == all;

    @override
    int get hashCode =>
        open.hashCode +
        closed.hashCode +
        all.hashCode;

  factory SupportTicketListCounts.fromJson(Map<String, dynamic> json) => _$SupportTicketListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

