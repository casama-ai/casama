// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_delivery_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RoutineDeliveryListCWProxy {
  RoutineDeliveryList items(List<RoutineDelivery> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `RoutineDeliveryList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// RoutineDeliveryList(...).copyWith(id: 12, name: "My name")
  /// ```
  RoutineDeliveryList call({List<RoutineDelivery> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfRoutineDeliveryList.copyWith(...)` or call `instanceOfRoutineDeliveryList.copyWith.fieldName(value)` for a single field.
class _$RoutineDeliveryListCWProxyImpl implements _$RoutineDeliveryListCWProxy {
  const _$RoutineDeliveryListCWProxyImpl(this._value);

  final RoutineDeliveryList _value;

  @override
  RoutineDeliveryList items(List<RoutineDelivery> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `RoutineDeliveryList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// RoutineDeliveryList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  RoutineDeliveryList call({Object? items = const $CopyWithPlaceholder()}) {
    return RoutineDeliveryList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<RoutineDelivery>,
    );
  }
}

extension $RoutineDeliveryListCopyWith on RoutineDeliveryList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfRoutineDeliveryList.copyWith(...)` or `instanceOfRoutineDeliveryList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RoutineDeliveryListCWProxy get copyWith =>
      _$RoutineDeliveryListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoutineDeliveryList _$RoutineDeliveryListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RoutineDeliveryList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = RoutineDeliveryList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => RoutineDelivery.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RoutineDeliveryListToJson(
  RoutineDeliveryList instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
