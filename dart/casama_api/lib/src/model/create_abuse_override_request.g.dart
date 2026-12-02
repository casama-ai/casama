// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_abuse_override_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CreateAbuseOverrideRequestCWProxy {
  CreateAbuseOverrideRequest kind(CreateAbuseOverrideRequestKindEnum kind);

  CreateAbuseOverrideRequest target(String target);

  CreateAbuseOverrideRequest cap(int? cap);

  CreateAbuseOverrideRequest note(String? note);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CreateAbuseOverrideRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CreateAbuseOverrideRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  CreateAbuseOverrideRequest call({
    CreateAbuseOverrideRequestKindEnum kind,
    String target,
    int? cap,
    String? note,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfCreateAbuseOverrideRequest.copyWith(...)` or call `instanceOfCreateAbuseOverrideRequest.copyWith.fieldName(value)` for a single field.
class _$CreateAbuseOverrideRequestCWProxyImpl
    implements _$CreateAbuseOverrideRequestCWProxy {
  const _$CreateAbuseOverrideRequestCWProxyImpl(this._value);

  final CreateAbuseOverrideRequest _value;

  @override
  CreateAbuseOverrideRequest kind(CreateAbuseOverrideRequestKindEnum kind) =>
      call(kind: kind);

  @override
  CreateAbuseOverrideRequest target(String target) => call(target: target);

  @override
  CreateAbuseOverrideRequest cap(int? cap) => call(cap: cap);

  @override
  CreateAbuseOverrideRequest note(String? note) => call(note: note);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `CreateAbuseOverrideRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// CreateAbuseOverrideRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  CreateAbuseOverrideRequest call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? target = const $CopyWithPlaceholder(),
    Object? cap = const $CopyWithPlaceholder(),
    Object? note = const $CopyWithPlaceholder(),
  }) {
    return CreateAbuseOverrideRequest(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as CreateAbuseOverrideRequestKindEnum,
      target: target == const $CopyWithPlaceholder() || target == null
          ? _value.target
          // ignore: cast_nullable_to_non_nullable
          : target as String,
      cap: cap == const $CopyWithPlaceholder()
          ? _value.cap
          // ignore: cast_nullable_to_non_nullable
          : cap as int?,
      note: note == const $CopyWithPlaceholder()
          ? _value.note
          // ignore: cast_nullable_to_non_nullable
          : note as String?,
    );
  }
}

extension $CreateAbuseOverrideRequestCopyWith on CreateAbuseOverrideRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfCreateAbuseOverrideRequest.copyWith(...)` or `instanceOfCreateAbuseOverrideRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CreateAbuseOverrideRequestCWProxy get copyWith =>
      _$CreateAbuseOverrideRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateAbuseOverrideRequest _$CreateAbuseOverrideRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateAbuseOverrideRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['kind', 'target']);
  final val = CreateAbuseOverrideRequest(
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(_$CreateAbuseOverrideRequestKindEnumEnumMap, v),
    ),
    target: $checkedConvert('target', (v) => v as String),
    cap: $checkedConvert('cap', (v) => (v as num?)?.toInt()),
    note: $checkedConvert('note', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$CreateAbuseOverrideRequestToJson(
  CreateAbuseOverrideRequest instance,
) => <String, dynamic>{
  'kind': _$CreateAbuseOverrideRequestKindEnumEnumMap[instance.kind]!,
  'target': instance.target,
  'cap': ?instance.cap,
  'note': ?instance.note,
};

const _$CreateAbuseOverrideRequestKindEnumEnumMap = {
  CreateAbuseOverrideRequestKindEnum.allowDomain: 'allow_domain',
  CreateAbuseOverrideRequestKindEnum.allowUser: 'allow_user',
  CreateAbuseOverrideRequestKindEnum.blockDomain: 'block_domain',
  CreateAbuseOverrideRequestKindEnum.holdUserFree: 'hold_user_free',
};
