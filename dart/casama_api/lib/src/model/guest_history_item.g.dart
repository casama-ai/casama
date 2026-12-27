// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_history_item.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GuestHistoryItemCWProxy {
  GuestHistoryItem role(GuestHistoryItemRoleEnum role);

  GuestHistoryItem text(String text);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GuestHistoryItem(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuestHistoryItem(...).copyWith(id: 12, name: "My name")
  /// ```
  GuestHistoryItem call({GuestHistoryItemRoleEnum role, String text});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGuestHistoryItem.copyWith(...)` or call `instanceOfGuestHistoryItem.copyWith.fieldName(value)` for a single field.
class _$GuestHistoryItemCWProxyImpl implements _$GuestHistoryItemCWProxy {
  const _$GuestHistoryItemCWProxyImpl(this._value);

  final GuestHistoryItem _value;

  @override
  GuestHistoryItem role(GuestHistoryItemRoleEnum role) => call(role: role);

  @override
  GuestHistoryItem text(String text) => call(text: text);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GuestHistoryItem(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuestHistoryItem(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GuestHistoryItem call({
    Object? role = const $CopyWithPlaceholder(),
    Object? text = const $CopyWithPlaceholder(),
  }) {
    return GuestHistoryItem(
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as GuestHistoryItemRoleEnum,
      text: text == const $CopyWithPlaceholder() || text == null
          ? _value.text
          // ignore: cast_nullable_to_non_nullable
          : text as String,
    );
  }
}

extension $GuestHistoryItemCopyWith on GuestHistoryItem {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGuestHistoryItem.copyWith(...)` or `instanceOfGuestHistoryItem.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GuestHistoryItemCWProxy get copyWith => _$GuestHistoryItemCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuestHistoryItem _$GuestHistoryItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GuestHistoryItem', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['role', 'text']);
      final val = GuestHistoryItem(
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(_$GuestHistoryItemRoleEnumEnumMap, v),
        ),
        text: $checkedConvert('text', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$GuestHistoryItemToJson(GuestHistoryItem instance) =>
    <String, dynamic>{
      'role': _$GuestHistoryItemRoleEnumEnumMap[instance.role]!,
      'text': instance.text,
    };

const _$GuestHistoryItemRoleEnumEnumMap = {
  GuestHistoryItemRoleEnum.user: 'user',
  GuestHistoryItemRoleEnum.assistant: 'assistant',
};
