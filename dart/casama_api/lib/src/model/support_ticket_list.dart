//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/support_ticket_list_counts.dart';
import 'package:casama_api/src/model/support_ticket_stats.dart';
import 'package:casama_api/src/model/support_ticket_row.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketList {
  /// Returns a new [SupportTicketList] instance.
  SupportTicketList({

    required  this.items,

     this.total,

     this.hasMore,

     this.counts,

     this.stats,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<SupportTicketRow> items;



  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'has_more',
    required: false,
    includeIfNull: false,
  )


  final bool? hasMore;



  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final SupportTicketListCounts? counts;



  @JsonKey(
    
    name: r'stats',
    required: false,
    includeIfNull: false,
  )


  final SupportTicketStats? stats;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.counts == counts &&
      other.stats == stats;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        counts.hashCode +
        stats.hashCode;

  factory SupportTicketList.fromJson(Map<String, dynamic> json) => _$SupportTicketListFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

