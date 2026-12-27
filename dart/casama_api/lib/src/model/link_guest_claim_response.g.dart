// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_guest_claim_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LinkGuestClaimResponseCWProxy {
  LinkGuestClaimResponse linked(bool linked);

  LinkGuestClaimResponse deductedUsd(num deductedUsd);

  LinkGuestClaimResponse importedMessages(int importedMessages);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `LinkGuestClaimResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// LinkGuestClaimResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  LinkGuestClaimResponse call({
    bool linked,
    num deductedUsd,
    int importedMessages,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfLinkGuestClaimResponse.copyWith(...)` or call `instanceOfLinkGuestClaimResponse.copyWith.fieldName(value)` for a single field.
class _$LinkGuestClaimResponseCWProxyImpl
    implements _$LinkGuestClaimResponseCWProxy {
  const _$LinkGuestClaimResponseCWProxyImpl(this._value);

  final LinkGuestClaimResponse _value;

  @override
  LinkGuestClaimResponse linked(bool linked) => call(linked: linked);

  @override
  LinkGuestClaimResponse deductedUsd(num deductedUsd) =>
      call(deductedUsd: deductedUsd);

  @override
  LinkGuestClaimResponse importedMessages(int importedMessages) =>
      call(importedMessages: importedMessages);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `LinkGuestClaimResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// LinkGuestClaimResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  LinkGuestClaimResponse call({
    Object? linked = const $CopyWithPlaceholder(),
    Object? deductedUsd = const $CopyWithPlaceholder(),
    Object? importedMessages = const $CopyWithPlaceholder(),
  }) {
    return LinkGuestClaimResponse(
      linked: linked == const $CopyWithPlaceholder() || linked == null
          ? _value.linked
          // ignore: cast_nullable_to_non_nullable
          : linked as bool,
      deductedUsd:
          deductedUsd == const $CopyWithPlaceholder() || deductedUsd == null
          ? _value.deductedUsd
          // ignore: cast_nullable_to_non_nullable
          : deductedUsd as num,
      importedMessages:
          importedMessages == const $CopyWithPlaceholder() ||
              importedMessages == null
          ? _value.importedMessages
          // ignore: cast_nullable_to_non_nullable
          : importedMessages as int,
    );
  }
}

extension $LinkGuestClaimResponseCopyWith on LinkGuestClaimResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfLinkGuestClaimResponse.copyWith(...)` or `instanceOfLinkGuestClaimResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LinkGuestClaimResponseCWProxy get copyWith =>
      _$LinkGuestClaimResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinkGuestClaimResponse _$LinkGuestClaimResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'LinkGuestClaimResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['linked', 'deducted_usd', 'imported_messages'],
    );
    final val = LinkGuestClaimResponse(
      linked: $checkedConvert('linked', (v) => v as bool),
      deductedUsd: $checkedConvert('deducted_usd', (v) => v as num),
      importedMessages: $checkedConvert(
        'imported_messages',
        (v) => (v as num).toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'deductedUsd': 'deducted_usd',
    'importedMessages': 'imported_messages',
  },
);

Map<String, dynamic> _$LinkGuestClaimResponseToJson(
  LinkGuestClaimResponse instance,
) => <String, dynamic>{
  'linked': instance.linked,
  'deducted_usd': instance.deductedUsd,
  'imported_messages': instance.importedMessages,
};
