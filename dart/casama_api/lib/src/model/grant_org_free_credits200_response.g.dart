// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grant_org_free_credits200_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GrantOrgFreeCredits200ResponseCWProxy {
  GrantOrgFreeCredits200Response ok(bool ok);

  GrantOrgFreeCredits200Response grantedUsd(num grantedUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GrantOrgFreeCredits200Response(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GrantOrgFreeCredits200Response(...).copyWith(id: 12, name: "My name")
  /// ```
  GrantOrgFreeCredits200Response call({bool ok, num grantedUsd});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGrantOrgFreeCredits200Response.copyWith(...)` or call `instanceOfGrantOrgFreeCredits200Response.copyWith.fieldName(value)` for a single field.
class _$GrantOrgFreeCredits200ResponseCWProxyImpl
    implements _$GrantOrgFreeCredits200ResponseCWProxy {
  const _$GrantOrgFreeCredits200ResponseCWProxyImpl(this._value);

  final GrantOrgFreeCredits200Response _value;

  @override
  GrantOrgFreeCredits200Response ok(bool ok) => call(ok: ok);

  @override
  GrantOrgFreeCredits200Response grantedUsd(num grantedUsd) =>
      call(grantedUsd: grantedUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GrantOrgFreeCredits200Response(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GrantOrgFreeCredits200Response(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GrantOrgFreeCredits200Response call({
    Object? ok = const $CopyWithPlaceholder(),
    Object? grantedUsd = const $CopyWithPlaceholder(),
  }) {
    return GrantOrgFreeCredits200Response(
      ok: ok == const $CopyWithPlaceholder() || ok == null
          ? _value.ok
          // ignore: cast_nullable_to_non_nullable
          : ok as bool,
      grantedUsd:
          grantedUsd == const $CopyWithPlaceholder() || grantedUsd == null
          ? _value.grantedUsd
          // ignore: cast_nullable_to_non_nullable
          : grantedUsd as num,
    );
  }
}

extension $GrantOrgFreeCredits200ResponseCopyWith
    on GrantOrgFreeCredits200Response {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGrantOrgFreeCredits200Response.copyWith(...)` or `instanceOfGrantOrgFreeCredits200Response.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GrantOrgFreeCredits200ResponseCWProxy get copyWith =>
      _$GrantOrgFreeCredits200ResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GrantOrgFreeCredits200Response _$GrantOrgFreeCredits200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GrantOrgFreeCredits200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['ok', 'granted_usd']);
  final val = GrantOrgFreeCredits200Response(
    ok: $checkedConvert('ok', (v) => v as bool),
    grantedUsd: $checkedConvert('granted_usd', (v) => v as num),
  );
  return val;
}, fieldKeyMap: const {'grantedUsd': 'granted_usd'});

Map<String, dynamic> _$GrantOrgFreeCredits200ResponseToJson(
  GrantOrgFreeCredits200Response instance,
) => <String, dynamic>{'ok': instance.ok, 'granted_usd': instance.grantedUsd};
