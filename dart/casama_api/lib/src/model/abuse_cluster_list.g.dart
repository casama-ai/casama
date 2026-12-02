// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_cluster_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseClusterListCWProxy {
  AbuseClusterList items(List<AbuseCluster> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterList(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseClusterList call({List<AbuseCluster> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseClusterList.copyWith(...)` or call `instanceOfAbuseClusterList.copyWith.fieldName(value)` for a single field.
class _$AbuseClusterListCWProxyImpl implements _$AbuseClusterListCWProxy {
  const _$AbuseClusterListCWProxyImpl(this._value);

  final AbuseClusterList _value;

  @override
  AbuseClusterList items(List<AbuseCluster> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseClusterList call({Object? items = const $CopyWithPlaceholder()}) {
    return AbuseClusterList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AbuseCluster>,
    );
  }
}

extension $AbuseClusterListCopyWith on AbuseClusterList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseClusterList.copyWith(...)` or `instanceOfAbuseClusterList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseClusterListCWProxy get copyWith => _$AbuseClusterListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseClusterList _$AbuseClusterListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AbuseClusterList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = AbuseClusterList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AbuseCluster.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AbuseClusterListToJson(AbuseClusterList instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
