// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_override_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseOverrideListCWProxy {
  AbuseOverrideList items(List<AbuseOverride> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseOverrideList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseOverrideList(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseOverrideList call({List<AbuseOverride> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseOverrideList.copyWith(...)` or call `instanceOfAbuseOverrideList.copyWith.fieldName(value)` for a single field.
class _$AbuseOverrideListCWProxyImpl implements _$AbuseOverrideListCWProxy {
  const _$AbuseOverrideListCWProxyImpl(this._value);

  final AbuseOverrideList _value;

  @override
  AbuseOverrideList items(List<AbuseOverride> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseOverrideList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseOverrideList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseOverrideList call({Object? items = const $CopyWithPlaceholder()}) {
    return AbuseOverrideList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AbuseOverride>,
    );
  }
}

extension $AbuseOverrideListCopyWith on AbuseOverrideList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseOverrideList.copyWith(...)` or `instanceOfAbuseOverrideList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseOverrideListCWProxy get copyWith =>
      _$AbuseOverrideListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseOverrideList _$AbuseOverrideListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AbuseOverrideList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = AbuseOverrideList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AbuseOverride.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AbuseOverrideListToJson(AbuseOverrideList instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
