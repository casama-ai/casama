//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'waitlist_stats_days_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WaitlistStatsDaysInner {
  /// Returns a new [WaitlistStatsDaysInner] instance.
  WaitlistStatsDaysInner({

    required  this.day,

    required  this.listed,

    required  this.admitted,

    required  this.joined,
  });

  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final String day;



  @JsonKey(
    
    name: r'listed',
    required: true,
    includeIfNull: false,
  )


  final int listed;



  @JsonKey(
    
    name: r'admitted',
    required: true,
    includeIfNull: false,
  )


  final int admitted;



  @JsonKey(
    
    name: r'joined',
    required: true,
    includeIfNull: false,
  )


  final int joined;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WaitlistStatsDaysInner &&
      other.day == day &&
      other.listed == listed &&
      other.admitted == admitted &&
      other.joined == joined;

    @override
    int get hashCode =>
        day.hashCode +
        listed.hashCode +
        admitted.hashCode +
        joined.hashCode;

  factory WaitlistStatsDaysInner.fromJson(Map<String, dynamic> json) => _$WaitlistStatsDaysInnerFromJson(json);

  Map<String, dynamic> toJson() => _$WaitlistStatsDaysInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

