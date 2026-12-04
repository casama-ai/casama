//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_cluster_account.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseClusterAccount {
  /// Returns a new [AbuseClusterAccount] instance.
  AbuseClusterAccount({

    required  this.userId,

    required  this.email,

    required  this.displayName,

    required  this.provider,

    required  this.plan,

    required  this.suspended,

    required  this.freeSpendUsd,

    required  this.grantedUsd,

    required  this.withheldCount,

    required  this.createdAt,

    required  this.lastSeenAt,
  });

  @JsonKey(
    
    name: r'user_id',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'email',
    required: true,
    includeIfNull: true,
  )


  final String? email;



  @JsonKey(
    
    name: r'display_name',
    required: true,
    includeIfNull: true,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: true,
  )


  final String? provider;



  @JsonKey(
    
    name: r'plan',
    required: true,
    includeIfNull: true,
  )


  final String? plan;



  @JsonKey(
    
    name: r'suspended',
    required: true,
    includeIfNull: false,
  )


  final bool suspended;



  @JsonKey(
    
    name: r'free_spend_usd',
    required: true,
    includeIfNull: false,
  )


  final num freeSpendUsd;



  @JsonKey(
    
    name: r'granted_usd',
    required: true,
    includeIfNull: false,
  )


  final num grantedUsd;



  @JsonKey(
    
    name: r'withheld_count',
    required: true,
    includeIfNull: false,
  )


  final int withheldCount;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final String createdAt;



  @JsonKey(
    
    name: r'last_seen_at',
    required: true,
    includeIfNull: false,
  )


  final String lastSeenAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseClusterAccount &&
      other.userId == userId &&
      other.email == email &&
      other.displayName == displayName &&
      other.provider == provider &&
      other.plan == plan &&
      other.suspended == suspended &&
      other.freeSpendUsd == freeSpendUsd &&
      other.grantedUsd == grantedUsd &&
      other.withheldCount == withheldCount &&
      other.createdAt == createdAt &&
      other.lastSeenAt == lastSeenAt;

    @override
    int get hashCode =>
        userId.hashCode +
        (email == null ? 0 : email.hashCode) +
        (displayName == null ? 0 : displayName.hashCode) +
        (provider == null ? 0 : provider.hashCode) +
        (plan == null ? 0 : plan.hashCode) +
        suspended.hashCode +
        freeSpendUsd.hashCode +
        grantedUsd.hashCode +
        withheldCount.hashCode +
        createdAt.hashCode +
        lastSeenAt.hashCode;

  factory AbuseClusterAccount.fromJson(Map<String, dynamic> json) => _$AbuseClusterAccountFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseClusterAccountToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

