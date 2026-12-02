//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_daily_activity.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserDailyActivity {
  /// Returns a new [AdminUserDailyActivity] instance.
  AdminUserDailyActivity({

    required  this.date,

    required  this.messages,

    required  this.costUsd,
  });

  @JsonKey(
    
    name: r'date',
    required: true,
    includeIfNull: false,
  )


  final String date;



  @JsonKey(
    
    name: r'messages',
    required: true,
    includeIfNull: false,
  )


  final int messages;



  @JsonKey(
    
    name: r'cost_usd',
    required: true,
    includeIfNull: false,
  )


  final num costUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserDailyActivity &&
      other.date == date &&
      other.messages == messages &&
      other.costUsd == costUsd;

    @override
    int get hashCode =>
        date.hashCode +
        messages.hashCode +
        costUsd.hashCode;

  factory AdminUserDailyActivity.fromJson(Map<String, dynamic> json) => _$AdminUserDailyActivityFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserDailyActivityToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

