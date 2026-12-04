//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/abuse_cluster.dart';
import 'package:casama_api/src/model/abuse_cluster_account.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_cluster_accounts_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseClusterAccountsResponse {
  /// Returns a new [AbuseClusterAccountsResponse] instance.
  AbuseClusterAccountsResponse({

    required  this.cluster,

    required  this.items,
  });

  @JsonKey(
    
    name: r'cluster',
    required: true,
    includeIfNull: false,
  )


  final AbuseCluster cluster;



  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AbuseClusterAccount> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseClusterAccountsResponse &&
      other.cluster == cluster &&
      other.items == items;

    @override
    int get hashCode =>
        cluster.hashCode +
        items.hashCode;

  factory AbuseClusterAccountsResponse.fromJson(Map<String, dynamic> json) => _$AbuseClusterAccountsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseClusterAccountsResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

