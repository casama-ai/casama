//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/abuse_cluster.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_cluster_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseClusterList {
  /// Returns a new [AbuseClusterList] instance.
  AbuseClusterList({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AbuseCluster> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseClusterList &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory AbuseClusterList.fromJson(Map<String, dynamic> json) => _$AbuseClusterListFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseClusterListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

