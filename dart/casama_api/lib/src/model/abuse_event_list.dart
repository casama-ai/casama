//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/abuse_event.dart';
import 'package:casama_api/src/model/abuse_event_list_days_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_event_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseEventList {
  /// Returns a new [AbuseEventList] instance.
  AbuseEventList({

    required  this.items,

     this.total,

     this.hasMore,

     this.countsByKind,

     this.days,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AbuseEvent> items;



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
    
    name: r'counts_by_kind',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? countsByKind;



  @JsonKey(
    
    name: r'days',
    required: false,
    includeIfNull: false,
  )


  final List<AbuseEventListDaysInner>? days;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseEventList &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore &&
      other.countsByKind == countsByKind &&
      other.days == days;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode +
        countsByKind.hashCode +
        days.hashCode;

  factory AbuseEventList.fromJson(Map<String, dynamic> json) => _$AbuseEventListFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseEventListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

