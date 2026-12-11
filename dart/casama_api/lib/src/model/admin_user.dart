//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUser {
  /// Returns a new [AdminUser] instance.
  AdminUser({

    required  this.id,

    required  this.email,

    required  this.createdAt,

    required  this.lastSignInAt,

    required  this.orgs,

     this.lastActiveAt,

     this.inactivityState,

     this.keep,

     this.team,

     this.owner,

     this.planCode,

     this.planStatus,

     this.paid,

     this.trial,

     this.country,

     this.platform,

     this.source_,

     this.appVersion,

     this.cost30dUsd,

     this.messages30d,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: true,
  )


  final String? email;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'last_sign_in_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastSignInAt;



  @JsonKey(
    
    name: r'orgs',
    required: true,
    includeIfNull: false,
  )


  final int orgs;



  @JsonKey(
    
    name: r'last_active_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastActiveAt;



  @JsonKey(
    
    name: r'inactivity_state',
    required: false,
    includeIfNull: false,
  )


  final AdminUserInactivityStateEnum? inactivityState;



  @JsonKey(
    
    name: r'keep',
    required: false,
    includeIfNull: false,
  )


  final bool? keep;



  @JsonKey(
    
    name: r'team',
    required: false,
    includeIfNull: false,
  )


  final bool? team;



  @JsonKey(
    
    name: r'owner',
    required: false,
    includeIfNull: false,
  )


  final bool? owner;



  @JsonKey(
    
    name: r'plan_code',
    required: false,
    includeIfNull: false,
  )


  final String? planCode;



  @JsonKey(
    
    name: r'plan_status',
    required: false,
    includeIfNull: false,
  )


  final String? planStatus;



  @JsonKey(
    
    name: r'paid',
    required: false,
    includeIfNull: false,
  )


  final bool? paid;



  @JsonKey(
    
    name: r'trial',
    required: false,
    includeIfNull: false,
  )


  final bool? trial;



  @JsonKey(
    
    name: r'country',
    required: false,
    includeIfNull: false,
  )


  final String? country;



  @JsonKey(
    
    name: r'platform',
    required: false,
    includeIfNull: false,
  )


  final String? platform;



  @JsonKey(
    
    name: r'source',
    required: false,
    includeIfNull: false,
  )


  final String? source_;



  @JsonKey(
    
    name: r'app_version',
    required: false,
    includeIfNull: false,
  )


  final String? appVersion;



  @JsonKey(
    
    name: r'cost_30d_usd',
    required: false,
    includeIfNull: false,
  )


  final num? cost30dUsd;



  @JsonKey(
    
    name: r'messages_30d',
    required: false,
    includeIfNull: false,
  )


  final int? messages30d;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUser &&
      other.id == id &&
      other.email == email &&
      other.createdAt == createdAt &&
      other.lastSignInAt == lastSignInAt &&
      other.orgs == orgs &&
      other.lastActiveAt == lastActiveAt &&
      other.inactivityState == inactivityState &&
      other.keep == keep &&
      other.team == team &&
      other.owner == owner &&
      other.planCode == planCode &&
      other.planStatus == planStatus &&
      other.paid == paid &&
      other.trial == trial &&
      other.country == country &&
      other.platform == platform &&
      other.source_ == source_ &&
      other.appVersion == appVersion &&
      other.cost30dUsd == cost30dUsd &&
      other.messages30d == messages30d;

    @override
    int get hashCode =>
        id.hashCode +
        (email == null ? 0 : email.hashCode) +
        createdAt.hashCode +
        (lastSignInAt == null ? 0 : lastSignInAt.hashCode) +
        orgs.hashCode +
        (lastActiveAt == null ? 0 : lastActiveAt.hashCode) +
        inactivityState.hashCode +
        keep.hashCode +
        team.hashCode +
        owner.hashCode +
        (planCode == null ? 0 : planCode.hashCode) +
        (planStatus == null ? 0 : planStatus.hashCode) +
        paid.hashCode +
        trial.hashCode +
        (country == null ? 0 : country.hashCode) +
        (platform == null ? 0 : platform.hashCode) +
        (source_ == null ? 0 : source_.hashCode) +
        (appVersion == null ? 0 : appVersion.hashCode) +
        cost30dUsd.hashCode +
        messages30d.hashCode;

  factory AdminUser.fromJson(Map<String, dynamic> json) => _$AdminUserFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AdminUserInactivityStateEnum {
@JsonValue(r'active')
active(r'active'),
@JsonValue(r'resting')
resting(r'resting'),
@JsonValue(r'files_soon')
filesSoon(r'files_soon'),
@JsonValue(r'removal_soon')
removalSoon(r'removal_soon'),
@JsonValue(r'removing')
removing(r'removing');

const AdminUserInactivityStateEnum(this.value);

final String value;

@override
String toString() => value;
}


