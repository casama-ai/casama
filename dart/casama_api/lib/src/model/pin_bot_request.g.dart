// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pin_bot_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PinBotRequestCWProxy {
  PinBotRequest pinned(bool pinned);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PinBotRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PinBotRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PinBotRequest call({bool pinned});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPinBotRequest.copyWith(...)` or call `instanceOfPinBotRequest.copyWith.fieldName(value)` for a single field.
class _$PinBotRequestCWProxyImpl implements _$PinBotRequestCWProxy {
  const _$PinBotRequestCWProxyImpl(this._value);

  final PinBotRequest _value;

  @override
  PinBotRequest pinned(bool pinned) => call(pinned: pinned);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PinBotRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PinBotRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PinBotRequest call({Object? pinned = const $CopyWithPlaceholder()}) {
    return PinBotRequest(
      pinned: pinned == const $CopyWithPlaceholder() || pinned == null
          ? _value.pinned
          // ignore: cast_nullable_to_non_nullable
          : pinned as bool,
    );
  }
}

extension $PinBotRequestCopyWith on PinBotRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPinBotRequest.copyWith(...)` or `instanceOfPinBotRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PinBotRequestCWProxy get copyWith => _$PinBotRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PinBotRequest _$PinBotRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PinBotRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['pinned']);
      final val = PinBotRequest(
        pinned: $checkedConvert('pinned', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$PinBotRequestToJson(PinBotRequest instance) =>
    <String, dynamic>{'pinned': instance.pinned};
