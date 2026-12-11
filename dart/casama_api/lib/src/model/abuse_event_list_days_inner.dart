//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_event_list_days_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseEventListDaysInner {
  /// Returns a new [AbuseEventListDaysInner] instance.
  AbuseEventListDaysInner({

    required  this.day,

    required  this.kind,

    required  this.count,
  });

  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final String day;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'count',
    required: true,
    includeIfNull: false,
  )


  final int count;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseEventListDaysInner &&
      other.day == day &&
      other.kind == kind &&
      other.count == count;

    @override
    int get hashCode =>
        day.hashCode +
        kind.hashCode +
        count.hashCode;

  factory AbuseEventListDaysInner.fromJson(Map<String, dynamic> json) => _$AbuseEventListDaysInnerFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseEventListDaysInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

