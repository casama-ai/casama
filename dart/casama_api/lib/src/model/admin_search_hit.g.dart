// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_search_hit.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminSearchHitCWProxy {
  AdminSearchHit kind(AdminSearchHitKindEnum kind);

  AdminSearchHit id(String id);

  AdminSearchHit title(String title);

  AdminSearchHit subtitle(String? subtitle);

  AdminSearchHit meta(String? meta);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminSearchHit(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminSearchHit(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminSearchHit call({
    AdminSearchHitKindEnum kind,
    String id,
    String title,
    String? subtitle,
    String? meta,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminSearchHit.copyWith(...)` or call `instanceOfAdminSearchHit.copyWith.fieldName(value)` for a single field.
class _$AdminSearchHitCWProxyImpl implements _$AdminSearchHitCWProxy {
  const _$AdminSearchHitCWProxyImpl(this._value);

  final AdminSearchHit _value;

  @override
  AdminSearchHit kind(AdminSearchHitKindEnum kind) => call(kind: kind);

  @override
  AdminSearchHit id(String id) => call(id: id);

  @override
  AdminSearchHit title(String title) => call(title: title);

  @override
  AdminSearchHit subtitle(String? subtitle) => call(subtitle: subtitle);

  @override
  AdminSearchHit meta(String? meta) => call(meta: meta);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminSearchHit(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminSearchHit(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminSearchHit call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? subtitle = const $CopyWithPlaceholder(),
    Object? meta = const $CopyWithPlaceholder(),
  }) {
    return AdminSearchHit(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as AdminSearchHitKindEnum,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      subtitle: subtitle == const $CopyWithPlaceholder()
          ? _value.subtitle
          // ignore: cast_nullable_to_non_nullable
          : subtitle as String?,
      meta: meta == const $CopyWithPlaceholder()
          ? _value.meta
          // ignore: cast_nullable_to_non_nullable
          : meta as String?,
    );
  }
}

extension $AdminSearchHitCopyWith on AdminSearchHit {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminSearchHit.copyWith(...)` or `instanceOfAdminSearchHit.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminSearchHitCWProxy get copyWith => _$AdminSearchHitCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminSearchHit _$AdminSearchHitFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminSearchHit', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['kind', 'id', 'title', 'subtitle', 'meta'],
      );
      final val = AdminSearchHit(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$AdminSearchHitKindEnumEnumMap, v),
        ),
        id: $checkedConvert('id', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        subtitle: $checkedConvert('subtitle', (v) => v as String?),
        meta: $checkedConvert('meta', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AdminSearchHitToJson(AdminSearchHit instance) =>
    <String, dynamic>{
      'kind': _$AdminSearchHitKindEnumEnumMap[instance.kind]!,
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'meta': instance.meta,
    };

const _$AdminSearchHitKindEnumEnumMap = {
  AdminSearchHitKindEnum.user: 'user',
  AdminSearchHitKindEnum.workspace: 'workspace',
  AdminSearchHitKindEnum.domain: 'domain',
  AdminSearchHitKindEnum.ticket: 'ticket',
  AdminSearchHitKindEnum.discount: 'discount',
  AdminSearchHitKindEnum.license: 'license',
  AdminSearchHitKindEnum.waitlist: 'waitlist',
  AdminSearchHitKindEnum.feedback: 'feedback',
};
