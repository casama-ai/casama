// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_journey_event.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserJourneyEventCWProxy {
  AdminUserJourneyEvent id(int id);

  AdminUserJourneyEvent kind(String kind);

  AdminUserJourneyEvent title(String title);

  AdminUserJourneyEvent body(String body);

  AdminUserJourneyEvent createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneyEvent(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneyEvent(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserJourneyEvent call({
    int id,
    String kind,
    String title,
    String body,
    DateTime createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserJourneyEvent.copyWith(...)` or call `instanceOfAdminUserJourneyEvent.copyWith.fieldName(value)` for a single field.
class _$AdminUserJourneyEventCWProxyImpl
    implements _$AdminUserJourneyEventCWProxy {
  const _$AdminUserJourneyEventCWProxyImpl(this._value);

  final AdminUserJourneyEvent _value;

  @override
  AdminUserJourneyEvent id(int id) => call(id: id);

  @override
  AdminUserJourneyEvent kind(String kind) => call(kind: kind);

  @override
  AdminUserJourneyEvent title(String title) => call(title: title);

  @override
  AdminUserJourneyEvent body(String body) => call(body: body);

  @override
  AdminUserJourneyEvent createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneyEvent(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneyEvent(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserJourneyEvent call({
    Object? id = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? body = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AdminUserJourneyEvent(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as String,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      body: body == const $CopyWithPlaceholder() || body == null
          ? _value.body
          // ignore: cast_nullable_to_non_nullable
          : body as String,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $AdminUserJourneyEventCopyWith on AdminUserJourneyEvent {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserJourneyEvent.copyWith(...)` or `instanceOfAdminUserJourneyEvent.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserJourneyEventCWProxy get copyWith =>
      _$AdminUserJourneyEventCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserJourneyEvent _$AdminUserJourneyEventFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserJourneyEvent', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'kind', 'title', 'body', 'created_at'],
  );
  final val = AdminUserJourneyEvent(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    kind: $checkedConvert('kind', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    body: $checkedConvert('body', (v) => v as String),
    createdAt: $checkedConvert(
      'created_at',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'createdAt': 'created_at'});

Map<String, dynamic> _$AdminUserJourneyEventToJson(
  AdminUserJourneyEvent instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'title': instance.title,
  'body': instance.body,
  'created_at': instance.createdAt.toIso8601String(),
};
