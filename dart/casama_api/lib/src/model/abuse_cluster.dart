//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_cluster.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseCluster {
  /// Returns a new [AbuseCluster] instance.
  AbuseCluster({

    required  this.id,

    required  this.signalKind,

    required  this.label,

    required  this.accountCount,

    required  this.freeSpendUsd,

    required  this.referralUsd,

    required  this.status,

     this.autoHeld,

    required  this.createdAt,

    required  this.updatedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'signal_kind',
    required: true,
    includeIfNull: false,
  )


  final String signalKind;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: true,
  )


  final String? label;



  @JsonKey(
    
    name: r'account_count',
    required: true,
    includeIfNull: false,
  )


  final int accountCount;



  @JsonKey(
    
    name: r'free_spend_usd',
    required: true,
    includeIfNull: false,
  )


  final num freeSpendUsd;



  @JsonKey(
    
    name: r'referral_usd',
    required: true,
    includeIfNull: false,
  )


  final num referralUsd;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final AbuseClusterStatusEnum status;



  @JsonKey(
    
    name: r'auto_held',
    required: false,
    includeIfNull: false,
  )


  final bool? autoHeld;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final String createdAt;



  @JsonKey(
    
    name: r'updated_at',
    required: true,
    includeIfNull: false,
  )


  final String updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseCluster &&
      other.id == id &&
      other.signalKind == signalKind &&
      other.label == label &&
      other.accountCount == accountCount &&
      other.freeSpendUsd == freeSpendUsd &&
      other.referralUsd == referralUsd &&
      other.status == status &&
      other.autoHeld == autoHeld &&
      other.createdAt == createdAt &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        signalKind.hashCode +
        (label == null ? 0 : label.hashCode) +
        accountCount.hashCode +
        freeSpendUsd.hashCode +
        referralUsd.hashCode +
        status.hashCode +
        autoHeld.hashCode +
        createdAt.hashCode +
        updatedAt.hashCode;

  factory AbuseCluster.fromJson(Map<String, dynamic> json) => _$AbuseClusterFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseClusterToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AbuseClusterStatusEnum {
@JsonValue(r'open')
open(r'open'),
@JsonValue(r'allowed')
allowed(r'allowed'),
@JsonValue(r'held')
held(r'held'),
@JsonValue(r'suspended')
suspended(r'suspended');

const AbuseClusterStatusEnum(this.value);

final String value;

@override
String toString() => value;
}


