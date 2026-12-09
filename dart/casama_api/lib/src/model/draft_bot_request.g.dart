// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'draft_bot_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DraftBotRequestCWProxy {
  DraftBotRequest orgId(String orgId);

  DraftBotRequest description(String description);

  DraftBotRequest locale(String? locale);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `DraftBotRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DraftBotRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  DraftBotRequest call({String orgId, String description, String? locale});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfDraftBotRequest.copyWith(...)` or call `instanceOfDraftBotRequest.copyWith.fieldName(value)` for a single field.
class _$DraftBotRequestCWProxyImpl implements _$DraftBotRequestCWProxy {
  const _$DraftBotRequestCWProxyImpl(this._value);

  final DraftBotRequest _value;

  @override
  DraftBotRequest orgId(String orgId) => call(orgId: orgId);

  @override
  DraftBotRequest description(String description) =>
      call(description: description);

  @override
  DraftBotRequest locale(String? locale) => call(locale: locale);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `DraftBotRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DraftBotRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  DraftBotRequest call({
    Object? orgId = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? locale = const $CopyWithPlaceholder(),
  }) {
    return DraftBotRequest(
      orgId: orgId == const $CopyWithPlaceholder() || orgId == null
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String,
      description:
          description == const $CopyWithPlaceholder() || description == null
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String,
      locale: locale == const $CopyWithPlaceholder()
          ? _value.locale
          // ignore: cast_nullable_to_non_nullable
          : locale as String?,
    );
  }
}

extension $DraftBotRequestCopyWith on DraftBotRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfDraftBotRequest.copyWith(...)` or `instanceOfDraftBotRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DraftBotRequestCWProxy get copyWith => _$DraftBotRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DraftBotRequest _$DraftBotRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DraftBotRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['org_id', 'description']);
      final val = DraftBotRequest(
        orgId: $checkedConvert('org_id', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        locale: $checkedConvert('locale', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'orgId': 'org_id'});

Map<String, dynamic> _$DraftBotRequestToJson(DraftBotRequest instance) =>
    <String, dynamic>{
      'org_id': instance.orgId,
      'description': instance.description,
      'locale': ?instance.locale,
    };
