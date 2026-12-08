// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_creation_preview_link.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminCreationPreviewLinkCWProxy {
  AdminCreationPreviewLink url(String url);

  AdminCreationPreviewLink expiresAt(DateTime expiresAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminCreationPreviewLink(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminCreationPreviewLink(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminCreationPreviewLink call({String url, DateTime expiresAt});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminCreationPreviewLink.copyWith(...)` or call `instanceOfAdminCreationPreviewLink.copyWith.fieldName(value)` for a single field.
class _$AdminCreationPreviewLinkCWProxyImpl
    implements _$AdminCreationPreviewLinkCWProxy {
  const _$AdminCreationPreviewLinkCWProxyImpl(this._value);

  final AdminCreationPreviewLink _value;

  @override
  AdminCreationPreviewLink url(String url) => call(url: url);

  @override
  AdminCreationPreviewLink expiresAt(DateTime expiresAt) =>
      call(expiresAt: expiresAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminCreationPreviewLink(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminCreationPreviewLink(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminCreationPreviewLink call({
    Object? url = const $CopyWithPlaceholder(),
    Object? expiresAt = const $CopyWithPlaceholder(),
  }) {
    return AdminCreationPreviewLink(
      url: url == const $CopyWithPlaceholder() || url == null
          ? _value.url
          // ignore: cast_nullable_to_non_nullable
          : url as String,
      expiresAt: expiresAt == const $CopyWithPlaceholder() || expiresAt == null
          ? _value.expiresAt
          // ignore: cast_nullable_to_non_nullable
          : expiresAt as DateTime,
    );
  }
}

extension $AdminCreationPreviewLinkCopyWith on AdminCreationPreviewLink {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminCreationPreviewLink.copyWith(...)` or `instanceOfAdminCreationPreviewLink.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminCreationPreviewLinkCWProxy get copyWith =>
      _$AdminCreationPreviewLinkCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminCreationPreviewLink _$AdminCreationPreviewLinkFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminCreationPreviewLink', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['url', 'expires_at']);
  final val = AdminCreationPreviewLink(
    url: $checkedConvert('url', (v) => v as String),
    expiresAt: $checkedConvert(
      'expires_at',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'expiresAt': 'expires_at'});

Map<String, dynamic> _$AdminCreationPreviewLinkToJson(
  AdminCreationPreviewLink instance,
) => <String, dynamic>{
  'url': instance.url,
  'expires_at': instance.expiresAt.toIso8601String(),
};
