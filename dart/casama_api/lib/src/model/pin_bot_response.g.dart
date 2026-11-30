// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pin_bot_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PinBotResponseCWProxy {
  PinBotResponse botId(String botId);

  PinBotResponse pinned(bool pinned);

  PinBotResponse pinnedAt(DateTime? pinnedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PinBotResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PinBotResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PinBotResponse call({String botId, bool pinned, DateTime? pinnedAt});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPinBotResponse.copyWith(...)` or call `instanceOfPinBotResponse.copyWith.fieldName(value)` for a single field.
class _$PinBotResponseCWProxyImpl implements _$PinBotResponseCWProxy {
  const _$PinBotResponseCWProxyImpl(this._value);

  final PinBotResponse _value;

  @override
  PinBotResponse botId(String botId) => call(botId: botId);

  @override
  PinBotResponse pinned(bool pinned) => call(pinned: pinned);

  @override
  PinBotResponse pinnedAt(DateTime? pinnedAt) => call(pinnedAt: pinnedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PinBotResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PinBotResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PinBotResponse call({
    Object? botId = const $CopyWithPlaceholder(),
    Object? pinned = const $CopyWithPlaceholder(),
    Object? pinnedAt = const $CopyWithPlaceholder(),
  }) {
    return PinBotResponse(
      botId: botId == const $CopyWithPlaceholder() || botId == null
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String,
      pinned: pinned == const $CopyWithPlaceholder() || pinned == null
          ? _value.pinned
          // ignore: cast_nullable_to_non_nullable
          : pinned as bool,
      pinnedAt: pinnedAt == const $CopyWithPlaceholder()
          ? _value.pinnedAt
          // ignore: cast_nullable_to_non_nullable
          : pinnedAt as DateTime?,
    );
  }
}

extension $PinBotResponseCopyWith on PinBotResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPinBotResponse.copyWith(...)` or `instanceOfPinBotResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PinBotResponseCWProxy get copyWith => _$PinBotResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PinBotResponse _$PinBotResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PinBotResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['bot_id', 'pinned', 'pinned_at']);
      final val = PinBotResponse(
        botId: $checkedConvert('bot_id', (v) => v as String),
        pinned: $checkedConvert('pinned', (v) => v as bool),
        pinnedAt: $checkedConvert(
          'pinned_at',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'botId': 'bot_id', 'pinnedAt': 'pinned_at'});

Map<String, dynamic> _$PinBotResponseToJson(PinBotResponse instance) =>
    <String, dynamic>{
      'bot_id': instance.botId,
      'pinned': instance.pinned,
      'pinned_at': instance.pinnedAt?.toIso8601String(),
    };
