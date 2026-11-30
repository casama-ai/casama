// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_integration_account_bots200_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SetIntegrationAccountBots200ResponseCWProxy {
  SetIntegrationAccountBots200Response ok(bool ok);

  SetIntegrationAccountBots200Response botIds(List<String> botIds);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetIntegrationAccountBots200Response(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetIntegrationAccountBots200Response(...).copyWith(id: 12, name: "My name")
  /// ```
  SetIntegrationAccountBots200Response call({bool ok, List<String> botIds});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSetIntegrationAccountBots200Response.copyWith(...)` or call `instanceOfSetIntegrationAccountBots200Response.copyWith.fieldName(value)` for a single field.
class _$SetIntegrationAccountBots200ResponseCWProxyImpl
    implements _$SetIntegrationAccountBots200ResponseCWProxy {
  const _$SetIntegrationAccountBots200ResponseCWProxyImpl(this._value);

  final SetIntegrationAccountBots200Response _value;

  @override
  SetIntegrationAccountBots200Response ok(bool ok) => call(ok: ok);

  @override
  SetIntegrationAccountBots200Response botIds(List<String> botIds) =>
      call(botIds: botIds);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetIntegrationAccountBots200Response(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetIntegrationAccountBots200Response(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SetIntegrationAccountBots200Response call({
    Object? ok = const $CopyWithPlaceholder(),
    Object? botIds = const $CopyWithPlaceholder(),
  }) {
    return SetIntegrationAccountBots200Response(
      ok: ok == const $CopyWithPlaceholder() || ok == null
          ? _value.ok
          // ignore: cast_nullable_to_non_nullable
          : ok as bool,
      botIds: botIds == const $CopyWithPlaceholder() || botIds == null
          ? _value.botIds
          // ignore: cast_nullable_to_non_nullable
          : botIds as List<String>,
    );
  }
}

extension $SetIntegrationAccountBots200ResponseCopyWith
    on SetIntegrationAccountBots200Response {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSetIntegrationAccountBots200Response.copyWith(...)` or `instanceOfSetIntegrationAccountBots200Response.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SetIntegrationAccountBots200ResponseCWProxy get copyWith =>
      _$SetIntegrationAccountBots200ResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetIntegrationAccountBots200Response
_$SetIntegrationAccountBots200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SetIntegrationAccountBots200Response', json, (
      $checkedConvert,
    ) {
      $checkKeys(json, requiredKeys: const ['ok', 'bot_ids']);
      final val = SetIntegrationAccountBots200Response(
        ok: $checkedConvert('ok', (v) => v as bool),
        botIds: $checkedConvert(
          'bot_ids',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'botIds': 'bot_ids'});

Map<String, dynamic> _$SetIntegrationAccountBots200ResponseToJson(
  SetIntegrationAccountBots200Response instance,
) => <String, dynamic>{'ok': instance.ok, 'bot_ids': instance.botIds};
