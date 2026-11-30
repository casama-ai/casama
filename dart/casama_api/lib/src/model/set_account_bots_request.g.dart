// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_account_bots_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SetAccountBotsRequestCWProxy {
  SetAccountBotsRequest botIds(List<String>? botIds);

  SetAccountBotsRequest botId(String? botId);

  SetAccountBotsRequest enabled(bool? enabled);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetAccountBotsRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetAccountBotsRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  SetAccountBotsRequest call({
    List<String>? botIds,
    String? botId,
    bool? enabled,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSetAccountBotsRequest.copyWith(...)` or call `instanceOfSetAccountBotsRequest.copyWith.fieldName(value)` for a single field.
class _$SetAccountBotsRequestCWProxyImpl
    implements _$SetAccountBotsRequestCWProxy {
  const _$SetAccountBotsRequestCWProxyImpl(this._value);

  final SetAccountBotsRequest _value;

  @override
  SetAccountBotsRequest botIds(List<String>? botIds) => call(botIds: botIds);

  @override
  SetAccountBotsRequest botId(String? botId) => call(botId: botId);

  @override
  SetAccountBotsRequest enabled(bool? enabled) => call(enabled: enabled);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetAccountBotsRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetAccountBotsRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SetAccountBotsRequest call({
    Object? botIds = const $CopyWithPlaceholder(),
    Object? botId = const $CopyWithPlaceholder(),
    Object? enabled = const $CopyWithPlaceholder(),
  }) {
    return SetAccountBotsRequest(
      botIds: botIds == const $CopyWithPlaceholder()
          ? _value.botIds
          // ignore: cast_nullable_to_non_nullable
          : botIds as List<String>?,
      botId: botId == const $CopyWithPlaceholder()
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String?,
      enabled: enabled == const $CopyWithPlaceholder()
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool?,
    );
  }
}

extension $SetAccountBotsRequestCopyWith on SetAccountBotsRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSetAccountBotsRequest.copyWith(...)` or `instanceOfSetAccountBotsRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SetAccountBotsRequestCWProxy get copyWith =>
      _$SetAccountBotsRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetAccountBotsRequest _$SetAccountBotsRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SetAccountBotsRequest', json, ($checkedConvert) {
  final val = SetAccountBotsRequest(
    botIds: $checkedConvert(
      'bot_ids',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    botId: $checkedConvert('bot_id', (v) => v as String?),
    enabled: $checkedConvert('enabled', (v) => v as bool?),
  );
  return val;
}, fieldKeyMap: const {'botIds': 'bot_ids', 'botId': 'bot_id'});

Map<String, dynamic> _$SetAccountBotsRequestToJson(
  SetAccountBotsRequest instance,
) => <String, dynamic>{
  'bot_ids': ?instance.botIds,
  'bot_id': ?instance.botId,
  'enabled': ?instance.enabled,
};
