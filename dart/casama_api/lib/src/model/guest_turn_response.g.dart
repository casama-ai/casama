// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_turn_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GuestTurnResponseCWProxy {
  GuestTurnResponse reply(String reply);

  GuestTurnResponse turnNumber(int turnNumber);

  GuestTurnResponse turnsRemaining(int turnsRemaining);

  GuestTurnResponse requiresSignIn(bool requiresSignIn);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GuestTurnResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuestTurnResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  GuestTurnResponse call({
    String reply,
    int turnNumber,
    int turnsRemaining,
    bool requiresSignIn,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGuestTurnResponse.copyWith(...)` or call `instanceOfGuestTurnResponse.copyWith.fieldName(value)` for a single field.
class _$GuestTurnResponseCWProxyImpl implements _$GuestTurnResponseCWProxy {
  const _$GuestTurnResponseCWProxyImpl(this._value);

  final GuestTurnResponse _value;

  @override
  GuestTurnResponse reply(String reply) => call(reply: reply);

  @override
  GuestTurnResponse turnNumber(int turnNumber) => call(turnNumber: turnNumber);

  @override
  GuestTurnResponse turnsRemaining(int turnsRemaining) =>
      call(turnsRemaining: turnsRemaining);

  @override
  GuestTurnResponse requiresSignIn(bool requiresSignIn) =>
      call(requiresSignIn: requiresSignIn);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GuestTurnResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuestTurnResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GuestTurnResponse call({
    Object? reply = const $CopyWithPlaceholder(),
    Object? turnNumber = const $CopyWithPlaceholder(),
    Object? turnsRemaining = const $CopyWithPlaceholder(),
    Object? requiresSignIn = const $CopyWithPlaceholder(),
  }) {
    return GuestTurnResponse(
      reply: reply == const $CopyWithPlaceholder() || reply == null
          ? _value.reply
          // ignore: cast_nullable_to_non_nullable
          : reply as String,
      turnNumber:
          turnNumber == const $CopyWithPlaceholder() || turnNumber == null
          ? _value.turnNumber
          // ignore: cast_nullable_to_non_nullable
          : turnNumber as int,
      turnsRemaining:
          turnsRemaining == const $CopyWithPlaceholder() ||
              turnsRemaining == null
          ? _value.turnsRemaining
          // ignore: cast_nullable_to_non_nullable
          : turnsRemaining as int,
      requiresSignIn:
          requiresSignIn == const $CopyWithPlaceholder() ||
              requiresSignIn == null
          ? _value.requiresSignIn
          // ignore: cast_nullable_to_non_nullable
          : requiresSignIn as bool,
    );
  }
}

extension $GuestTurnResponseCopyWith on GuestTurnResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGuestTurnResponse.copyWith(...)` or `instanceOfGuestTurnResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GuestTurnResponseCWProxy get copyWith =>
      _$GuestTurnResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuestTurnResponse _$GuestTurnResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'GuestTurnResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'reply',
            'turn_number',
            'turns_remaining',
            'requires_sign_in',
          ],
        );
        final val = GuestTurnResponse(
          reply: $checkedConvert('reply', (v) => v as String),
          turnNumber: $checkedConvert('turn_number', (v) => (v as num).toInt()),
          turnsRemaining: $checkedConvert(
            'turns_remaining',
            (v) => (v as num).toInt(),
          ),
          requiresSignIn: $checkedConvert('requires_sign_in', (v) => v as bool),
        );
        return val;
      },
      fieldKeyMap: const {
        'turnNumber': 'turn_number',
        'turnsRemaining': 'turns_remaining',
        'requiresSignIn': 'requires_sign_in',
      },
    );

Map<String, dynamic> _$GuestTurnResponseToJson(GuestTurnResponse instance) =>
    <String, dynamic>{
      'reply': instance.reply,
      'turn_number': instance.turnNumber,
      'turns_remaining': instance.turnsRemaining,
      'requires_sign_in': instance.requiresSignIn,
    };
