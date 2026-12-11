//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_mail_addresses200_response_daily_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminMailAddresses200ResponseDailyInner {
  /// Returns a new [AdminMailAddresses200ResponseDailyInner] instance.
  AdminMailAddresses200ResponseDailyInner({

    required  this.day,

    required  this.sent,

    required  this.bounced,

    required  this.complained,
  });

  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final String day;



  @JsonKey(
    
    name: r'sent',
    required: true,
    includeIfNull: false,
  )


  final int sent;



  @JsonKey(
    
    name: r'bounced',
    required: true,
    includeIfNull: false,
  )


  final int bounced;



  @JsonKey(
    
    name: r'complained',
    required: true,
    includeIfNull: false,
  )


  final int complained;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminMailAddresses200ResponseDailyInner &&
      other.day == day &&
      other.sent == sent &&
      other.bounced == bounced &&
      other.complained == complained;

    @override
    int get hashCode =>
        day.hashCode +
        sent.hashCode +
        bounced.hashCode +
        complained.hashCode;

  factory AdminMailAddresses200ResponseDailyInner.fromJson(Map<String, dynamic> json) => _$AdminMailAddresses200ResponseDailyInnerFromJson(json);

  Map<String, dynamic> toJson() => _$AdminMailAddresses200ResponseDailyInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

