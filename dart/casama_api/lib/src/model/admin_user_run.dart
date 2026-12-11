//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_run.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserRun {
  /// Returns a new [AdminUserRun] instance.
  AdminUserRun({

    required  this.id,

    required  this.createdAt,

    required  this.orgId,

    required  this.botId,

    required  this.botName,

    required  this.status,

    required  this.trigger,

    required  this.costUsd,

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
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'trigger',
    required: true,
    includeIfNull: true,
  )


  final String? trigger;



  @JsonKey(
    
    name: r'cost_usd',
    required: true,
    includeIfNull: false,
  )


  final num costUsd;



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
    bool operator ==(Object other) => identical(this, other) || other is AdminUserRun &&
      other.id == id &&
      other.createdAt == createdAt &&
      other.orgId == orgId &&
      other.botId == botId &&
      other.botName == botName &&
      other.status == status &&
      other.trigger == trigger &&
      other.costUsd == costUsd &&
      other.errorCode == errorCode &&
      other.errorMessage == errorMessage;

    @override
    int get hashCode =>
        id.hashCode +
        createdAt.hashCode +
        orgId.hashCode +
        (botId == null ? 0 : botId.hashCode) +
        (botName == null ? 0 : botName.hashCode) +
        status.hashCode +
        (trigger == null ? 0 : trigger.hashCode) +
        costUsd.hashCode +
        (errorCode == null ? 0 : errorCode.hashCode) +
        (errorMessage == null ? 0 : errorMessage.hashCode);

  factory AdminUserRun.fromJson(Map<String, dynamic> json) => _$AdminUserRunFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserRunToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

