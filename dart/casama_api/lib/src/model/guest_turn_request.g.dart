// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_turn_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GuestTurnRequestCWProxy {
  GuestTurnRequest text(String text);

  GuestTurnRequest kind(GuestTurnRequestKindEnum? kind);

  GuestTurnRequest deviceClaimId(String deviceClaimId);

  GuestTurnRequest appCheckToken(String? appCheckToken);

  GuestTurnRequest history(List<GuestHistoryItem>? history);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GuestTurnRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuestTurnRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  GuestTurnRequest call({
    String text,
    GuestTurnRequestKindEnum? kind,
    String deviceClaimId,
    String? appCheckToken,
    List<GuestHistoryItem>? history,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGuestTurnRequest.copyWith(...)` or call `instanceOfGuestTurnRequest.copyWith.fieldName(value)` for a single field.
class _$GuestTurnRequestCWProxyImpl implements _$GuestTurnRequestCWProxy {
  const _$GuestTurnRequestCWProxyImpl(this._value);

  final GuestTurnRequest _value;

  @override
  GuestTurnRequest text(String text) => call(text: text);

  @override
  GuestTurnRequest kind(GuestTurnRequestKindEnum? kind) => call(kind: kind);

  @override
  GuestTurnRequest deviceClaimId(String deviceClaimId) =>
      call(deviceClaimId: deviceClaimId);

  @override
  GuestTurnRequest appCheckToken(String? appCheckToken) =>
      call(appCheckToken: appCheckToken);

  @override
  GuestTurnRequest history(List<GuestHistoryItem>? history) =>
      call(history: history);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GuestTurnRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GuestTurnRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GuestTurnRequest call({
    Object? text = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? deviceClaimId = const $CopyWithPlaceholder(),
    Object? appCheckToken = const $CopyWithPlaceholder(),
    Object? history = const $CopyWithPlaceholder(),
  }) {
    return GuestTurnRequest(
      text: text == const $CopyWithPlaceholder() || text == null
          ? _value.text
          // ignore: cast_nullable_to_non_nullable
          : text as String,
      kind: kind == const $CopyWithPlaceholder()
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as GuestTurnRequestKindEnum?,
      deviceClaimId:
          deviceClaimId == const $CopyWithPlaceholder() || deviceClaimId == null
          ? _value.deviceClaimId
          // ignore: cast_nullable_to_non_nullable
          : deviceClaimId as String,
      appCheckToken: appCheckToken == const $CopyWithPlaceholder()
          ? _value.appCheckToken
          // ignore: cast_nullable_to_non_nullable
          : appCheckToken as String?,
      history: history == const $CopyWithPlaceholder()
          ? _value.history
          // ignore: cast_nullable_to_non_nullable
          : history as List<GuestHistoryItem>?,
    );
  }
}

extension $GuestTurnRequestCopyWith on GuestTurnRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGuestTurnRequest.copyWith(...)` or `instanceOfGuestTurnRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GuestTurnRequestCWProxy get copyWith => _$GuestTurnRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuestTurnRequest _$GuestTurnRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'GuestTurnRequest',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['text', 'device_claim_id']);
    final val = GuestTurnRequest(
      text: $checkedConvert('text', (v) => v as String),
      kind: $checkedConvert(
        'kind',
        (v) => $enumDecodeNullable(_$GuestTurnRequestKindEnumEnumMap, v),
      ),
      deviceClaimId: $checkedConvert('device_claim_id', (v) => v as String),
      appCheckToken: $checkedConvert('app_check_token', (v) => v as String?),
      history: $checkedConvert(
        'history',
        (v) => (v as List<dynamic>?)
            ?.map((e) => GuestHistoryItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'deviceClaimId': 'device_claim_id',
    'appCheckToken': 'app_check_token',
  },
);

Map<String, dynamic> _$GuestTurnRequestToJson(GuestTurnRequest instance) =>
    <String, dynamic>{
      'text': instance.text,
      'kind': ?_$GuestTurnRequestKindEnumEnumMap[instance.kind],
      'device_claim_id': instance.deviceClaimId,
      'app_check_token': ?instance.appCheckToken,
      'history': ?instance.history?.map((e) => e.toJson()).toList(),
    };

const _$GuestTurnRequestKindEnumEnumMap = {
  GuestTurnRequestKindEnum.quickAsk: 'quick_ask',
  GuestTurnRequestKindEnum.studioImage: 'studio_image',
  GuestTurnRequestKindEnum.studioDoc: 'studio_doc',
  GuestTurnRequestKindEnum.other: 'other',
};
