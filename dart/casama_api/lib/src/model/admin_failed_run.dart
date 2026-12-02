//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_failed_run.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminFailedRun {
  /// Returns a new [AdminFailedRun] instance.
  AdminFailedRun({

    required  this.id,

    required  this.createdAt,

    required  this.orgId,

    required  this.orgName,

    required  this.userId,

    required  this.userEmail,

    required  this.botId,

    required  this.botName,

    required  this.trigger,

    required  this.model,

    required  this.errorCode,

    required  this.errorMessage,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'org_id',
    required: true,
    includeIfNull: false,
  )


  final String orgId;



  @JsonKey(
    
    name: r'org_name',
    required: true,
    includeIfNull: true,
  )


  final String? orgName;



  @JsonKey(
    
    name: r'user_id',
    required: true,
    includeIfNull: true,
  )


  final String? userId;



  @JsonKey(
    
    name: r'user_email',
    required: true,
    includeIfNull: true,
  )


  final String? userEmail;



  @JsonKey(
    
    name: r'bot_id',
    required: true,
    includeIfNull: true,
  )


  final String? botId;



  @JsonKey(
    
    name: r'bot_name',
    required: true,
    includeIfNull: true,
  )


  final String? botName;



  @JsonKey(
    
    name: r'trigger',
    required: true,
    includeIfNull: true,
  )


  final String? trigger;



  @JsonKey(
    
    name: r'model',
    required: true,
    includeIfNull: true,
  )


  final String? model;



  @JsonKey(
    
    name: r'error_code',
    required: true,
    includeIfNull: true,
  )


  final String? errorCode;



  @JsonKey(
    
    name: r'error_message',
    required: true,
    includeIfNull: true,
  )


  final String? errorMessage;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminFailedRun &&
      other.id == id &&
      other.createdAt == createdAt &&
      other.orgId == orgId &&
      other.orgName == orgName &&
      other.userId == userId &&
      other.userEmail == userEmail &&
      other.botId == botId &&
      other.botName == botName &&
      other.trigger == trigger &&
      other.model == model &&
      other.errorCode == errorCode &&
      other.errorMessage == errorMessage;

    @override
    int get hashCode =>
        id.hashCode +
        createdAt.hashCode +
        orgId.hashCode +
        (orgName == null ? 0 : orgName.hashCode) +
        (userId == null ? 0 : userId.hashCode) +
        (userEmail == null ? 0 : userEmail.hashCode) +
        (botId == null ? 0 : botId.hashCode) +
        (botName == null ? 0 : botName.hashCode) +
        (trigger == null ? 0 : trigger.hashCode) +
        (model == null ? 0 : model.hashCode) +
        (errorCode == null ? 0 : errorCode.hashCode) +
        (errorMessage == null ? 0 : errorMessage.hashCode);

  factory AdminFailedRun.fromJson(Map<String, dynamic> json) => _$AdminFailedRunFromJson(json);

  Map<String, dynamic> toJson() => _$AdminFailedRunToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

