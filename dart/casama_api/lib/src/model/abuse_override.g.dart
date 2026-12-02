// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_override.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseOverrideCWProxy {
  AbuseOverride id(String id);

  AbuseOverride kind(AbuseOverrideKindEnum kind);

  AbuseOverride target(String target);

  AbuseOverride cap(int? cap);

  AbuseOverride note(String? note);

  AbuseOverride createdAt(String createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseOverride(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseOverride(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseOverride call({
    String id,
    AbuseOverrideKindEnum kind,
    String target,
    int? cap,
    String? note,
    String createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseOverride.copyWith(...)` or call `instanceOfAbuseOverride.copyWith.fieldName(value)` for a single field.
class _$AbuseOverrideCWProxyImpl implements _$AbuseOverrideCWProxy {
  const _$AbuseOverrideCWProxyImpl(this._value);

  final AbuseOverride _value;

  @override
  AbuseOverride id(String id) => call(id: id);

  @override
  AbuseOverride kind(AbuseOverrideKindEnum kind) => call(kind: kind);

  @override
  AbuseOverride target(String target) => call(target: target);

  @override
  AbuseOverride cap(int? cap) => call(cap: cap);

  @override
  AbuseOverride note(String? note) => call(note: note);

  @override
  AbuseOverride createdAt(String createdAt) => call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseOverride(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseOverride(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseOverride call({
    Object? id = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? target = const $CopyWithPlaceholder(),
    Object? cap = const $CopyWithPlaceholder(),
    Object? note = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AbuseOverride(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as AbuseOverrideKindEnum,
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
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as String,
    );
  }
}

extension $AbuseOverrideCopyWith on AbuseOverride {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseOverride.copyWith(...)` or `instanceOfAbuseOverride.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseOverrideCWProxy get copyWith => _$AbuseOverrideCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseOverride _$AbuseOverrideFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AbuseOverride', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'kind',
          'target',
          'cap',
          'note',
          'created_at',
        ],
      );
      final val = AbuseOverride(
        id: $checkedConvert('id', (v) => v as String),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$AbuseOverrideKindEnumEnumMap, v),
        ),
        target: $checkedConvert('target', (v) => v as String),
        cap: $checkedConvert('cap', (v) => (v as num?)?.toInt()),
        note: $checkedConvert('note', (v) => v as String?),
        createdAt: $checkedConvert('created_at', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'createdAt': 'created_at'});

Map<String, dynamic> _$AbuseOverrideToJson(AbuseOverride instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$AbuseOverrideKindEnumEnumMap[instance.kind]!,
      'target': instance.target,
      'cap': instance.cap,
      'note': instance.note,
      'created_at': instance.createdAt,
    };

const _$AbuseOverrideKindEnumEnumMap = {
  AbuseOverrideKindEnum.allowDomain: 'allow_domain',
  AbuseOverrideKindEnum.allowUser: 'allow_user',
  AbuseOverrideKindEnum.blockDomain: 'block_domain',
  AbuseOverrideKindEnum.holdUserFree: 'hold_user_free',
};
