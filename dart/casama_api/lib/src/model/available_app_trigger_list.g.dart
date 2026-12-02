// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_app_trigger_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AvailableAppTriggerListCWProxy {
  AvailableAppTriggerList items(List<AvailableAppTrigger> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTriggerList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTriggerList(...).copyWith(id: 12, name: "My name")
  /// ```
  AvailableAppTriggerList call({List<AvailableAppTrigger> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAvailableAppTriggerList.copyWith(...)` or call `instanceOfAvailableAppTriggerList.copyWith.fieldName(value)` for a single field.
class _$AvailableAppTriggerListCWProxyImpl
    implements _$AvailableAppTriggerListCWProxy {
  const _$AvailableAppTriggerListCWProxyImpl(this._value);

  final AvailableAppTriggerList _value;

  @override
  AvailableAppTriggerList items(List<AvailableAppTrigger> items) =>
      call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTriggerList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTriggerList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AvailableAppTriggerList call({Object? items = const $CopyWithPlaceholder()}) {
    return AvailableAppTriggerList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AvailableAppTrigger>,
    );
  }
}

extension $AvailableAppTriggerListCopyWith on AvailableAppTriggerList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAvailableAppTriggerList.copyWith(...)` or `instanceOfAvailableAppTriggerList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AvailableAppTriggerListCWProxy get copyWith =>
      _$AvailableAppTriggerListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailableAppTriggerList _$AvailableAppTriggerListFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AvailableAppTriggerList', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = AvailableAppTriggerList(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => AvailableAppTrigger.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AvailableAppTriggerListToJson(
  AvailableAppTriggerList instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
