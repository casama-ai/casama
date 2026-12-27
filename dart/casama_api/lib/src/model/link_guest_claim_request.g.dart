// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_guest_claim_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LinkGuestClaimRequestCWProxy {
  LinkGuestClaimRequest orgId(String orgId);

  LinkGuestClaimRequest deviceClaimId(String deviceClaimId);

  LinkGuestClaimRequest previewMessages(
    List<GuestHistoryItem>? previewMessages,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `LinkGuestClaimRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// LinkGuestClaimRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  LinkGuestClaimRequest call({
    String orgId,
    String deviceClaimId,
    List<GuestHistoryItem>? previewMessages,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfLinkGuestClaimRequest.copyWith(...)` or call `instanceOfLinkGuestClaimRequest.copyWith.fieldName(value)` for a single field.
class _$LinkGuestClaimRequestCWProxyImpl
    implements _$LinkGuestClaimRequestCWProxy {
  const _$LinkGuestClaimRequestCWProxyImpl(this._value);

  final LinkGuestClaimRequest _value;

  @override
  LinkGuestClaimRequest orgId(String orgId) => call(orgId: orgId);

  @override
  LinkGuestClaimRequest deviceClaimId(String deviceClaimId) =>
      call(deviceClaimId: deviceClaimId);

  @override
  LinkGuestClaimRequest previewMessages(
    List<GuestHistoryItem>? previewMessages,
  ) => call(previewMessages: previewMessages);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `LinkGuestClaimRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// LinkGuestClaimRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  LinkGuestClaimRequest call({
    Object? orgId = const $CopyWithPlaceholder(),
    Object? deviceClaimId = const $CopyWithPlaceholder(),
    Object? previewMessages = const $CopyWithPlaceholder(),
  }) {
    return LinkGuestClaimRequest(
      orgId: orgId == const $CopyWithPlaceholder() || orgId == null
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String,
      deviceClaimId:
          deviceClaimId == const $CopyWithPlaceholder() || deviceClaimId == null
          ? _value.deviceClaimId
          // ignore: cast_nullable_to_non_nullable
          : deviceClaimId as String,
      previewMessages: previewMessages == const $CopyWithPlaceholder()
          ? _value.previewMessages
          // ignore: cast_nullable_to_non_nullable
          : previewMessages as List<GuestHistoryItem>?,
    );
  }
}

extension $LinkGuestClaimRequestCopyWith on LinkGuestClaimRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfLinkGuestClaimRequest.copyWith(...)` or `instanceOfLinkGuestClaimRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LinkGuestClaimRequestCWProxy get copyWith =>
      _$LinkGuestClaimRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LinkGuestClaimRequest _$LinkGuestClaimRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'LinkGuestClaimRequest',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['org_id', 'device_claim_id']);
    final val = LinkGuestClaimRequest(
      orgId: $checkedConvert('org_id', (v) => v as String),
      deviceClaimId: $checkedConvert('device_claim_id', (v) => v as String),
      previewMessages: $checkedConvert(
        'preview_messages',
        (v) => (v as List<dynamic>?)
            ?.map((e) => GuestHistoryItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'orgId': 'org_id',
    'deviceClaimId': 'device_claim_id',
    'previewMessages': 'preview_messages',
  },
);

Map<String, dynamic> _$LinkGuestClaimRequestToJson(
  LinkGuestClaimRequest instance,
) => <String, dynamic>{
  'org_id': instance.orgId,
  'device_claim_id': instance.deviceClaimId,
  'preview_messages': ?instance.previewMessages
      ?.map((e) => e.toJson())
      .toList(),
};
