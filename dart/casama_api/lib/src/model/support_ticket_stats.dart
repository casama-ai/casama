//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/support_ticket_stats_days_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_stats.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketStats {
  /// Returns a new [SupportTicketStats] instance.
  SupportTicketStats({

    required  this.medianFirstReplyMinutes,

    required  this.medianResolutionMinutes,

    required  this.days,
  });

  @JsonKey(
    
    name: r'median_first_reply_minutes',
    required: true,
    includeIfNull: true,
  )


  final num? medianFirstReplyMinutes;



  @JsonKey(
    
    name: r'median_resolution_minutes',
    required: true,
    includeIfNull: true,
  )


  final num? medianResolutionMinutes;



  @JsonKey(
    
    name: r'days',
    required: true,
    includeIfNull: false,
  )


  final List<SupportTicketStatsDaysInner> days;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketStats &&
      other.medianFirstReplyMinutes == medianFirstReplyMinutes &&
      other.medianResolutionMinutes == medianResolutionMinutes &&
      other.days == days;

    @override
    int get hashCode =>
        (medianFirstReplyMinutes == null ? 0 : medianFirstReplyMinutes.hashCode) +
        (medianResolutionMinutes == null ? 0 : medianResolutionMinutes.hashCode) +
        days.hashCode;

  factory SupportTicketStats.fromJson(Map<String, dynamic> json) => _$SupportTicketStatsFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketStatsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

