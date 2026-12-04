// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_cluster_accounts_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseClusterAccountsResponseCWProxy {
  AbuseClusterAccountsResponse cluster(AbuseCluster cluster);

  AbuseClusterAccountsResponse items(List<AbuseClusterAccount> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterAccountsResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterAccountsResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseClusterAccountsResponse call({
    AbuseCluster cluster,
    List<AbuseClusterAccount> items,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseClusterAccountsResponse.copyWith(...)` or call `instanceOfAbuseClusterAccountsResponse.copyWith.fieldName(value)` for a single field.
class _$AbuseClusterAccountsResponseCWProxyImpl
    implements _$AbuseClusterAccountsResponseCWProxy {
  const _$AbuseClusterAccountsResponseCWProxyImpl(this._value);

  final AbuseClusterAccountsResponse _value;

  @override
  AbuseClusterAccountsResponse cluster(AbuseCluster cluster) =>
      call(cluster: cluster);

  @override
  AbuseClusterAccountsResponse items(List<AbuseClusterAccount> items) =>
      call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterAccountsResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterAccountsResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseClusterAccountsResponse call({
    Object? cluster = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return AbuseClusterAccountsResponse(
      cluster: cluster == const $CopyWithPlaceholder() || cluster == null
          ? _value.cluster
          // ignore: cast_nullable_to_non_nullable
          : cluster as AbuseCluster,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AbuseClusterAccount>,
    );
  }
}

extension $AbuseClusterAccountsResponseCopyWith
    on AbuseClusterAccountsResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseClusterAccountsResponse.copyWith(...)` or `instanceOfAbuseClusterAccountsResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseClusterAccountsResponseCWProxy get copyWith =>
      _$AbuseClusterAccountsResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseClusterAccountsResponse _$AbuseClusterAccountsResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AbuseClusterAccountsResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['cluster', 'items']);
  final val = AbuseClusterAccountsResponse(
    cluster: $checkedConvert(
      'cluster',
      (v) => AbuseCluster.fromJson(v as Map<String, dynamic>),
    ),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => AbuseClusterAccount.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AbuseClusterAccountsResponseToJson(
  AbuseClusterAccountsResponse instance,
) => <String, dynamic>{
  'cluster': instance.cluster.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
};
