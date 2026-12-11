// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_channel_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgChannelSummaryCWProxy {
  AdminOrgChannelSummary id(String id);

  AdminOrgChannelSummary botId(String botId);

  AdminOrgChannelSummary kind(String kind);

  AdminOrgChannelSummary name(String name);

  AdminOrgChannelSummary enabled(bool enabled);

  AdminOrgChannelSummary lastInboundAt(DateTime? lastInboundAt);

  AdminOrgChannelSummary hasError(bool hasError);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgChannelSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgChannelSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgChannelSummary call({
    String id,
    String botId,
    String kind,
    String name,
    bool enabled,
    DateTime? lastInboundAt,
    bool hasError,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgChannelSummary.copyWith(...)` or call `instanceOfAdminOrgChannelSummary.copyWith.fieldName(value)` for a single field.
class _$AdminOrgChannelSummaryCWProxyImpl
    implements _$AdminOrgChannelSummaryCWProxy {
  const _$AdminOrgChannelSummaryCWProxyImpl(this._value);

  final AdminOrgChannelSummary _value;

  @override
  AdminOrgChannelSummary id(String id) => call(id: id);

  @override
  AdminOrgChannelSummary botId(String botId) => call(botId: botId);

  @override
  AdminOrgChannelSummary kind(String kind) => call(kind: kind);

  @override
  AdminOrgChannelSummary name(String name) => call(name: name);

  @override
  AdminOrgChannelSummary enabled(bool enabled) => call(enabled: enabled);

  @override
  AdminOrgChannelSummary lastInboundAt(DateTime? lastInboundAt) =>
      call(lastInboundAt: lastInboundAt);

  @override
  AdminOrgChannelSummary hasError(bool hasError) => call(hasError: hasError);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgChannelSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgChannelSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgChannelSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? botId = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? enabled = const $CopyWithPlaceholder(),
    Object? lastInboundAt = const $CopyWithPlaceholder(),
    Object? hasError = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgChannelSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      botId: botId == const $CopyWithPlaceholder() || botId == null
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      enabled: enabled == const $CopyWithPlaceholder() || enabled == null
          ? _value.enabled
          // ignore: cast_nullable_to_non_nullable
          : enabled as bool,
      lastInboundAt: lastInboundAt == const $CopyWithPlaceholder()
          ? _value.lastInboundAt
          // ignore: cast_nullable_to_non_nullable
          : lastInboundAt as DateTime?,
      hasError: hasError == const $CopyWithPlaceholder() || hasError == null
          ? _value.hasError
          // ignore: cast_nullable_to_non_nullable
          : hasError as bool,
    );
  }
}

extension $AdminOrgChannelSummaryCopyWith on AdminOrgChannelSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgChannelSummary.copyWith(...)` or `instanceOfAdminOrgChannelSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgChannelSummaryCWProxy get copyWith =>
      _$AdminOrgChannelSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgChannelSummary _$AdminOrgChannelSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminOrgChannelSummary',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'bot_id',
        'kind',
        'name',
        'enabled',
        'last_inbound_at',
        'has_error',
      ],
    );
    final val = AdminOrgChannelSummary(
      id: $checkedConvert('id', (v) => v as String),
      botId: $checkedConvert('bot_id', (v) => v as String),
      kind: $checkedConvert('kind', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      enabled: $checkedConvert('enabled', (v) => v as bool),
      lastInboundAt: $checkedConvert(
        'last_inbound_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      hasError: $checkedConvert('has_error', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'botId': 'bot_id',
    'lastInboundAt': 'last_inbound_at',
    'hasError': 'has_error',
  },
);

Map<String, dynamic> _$AdminOrgChannelSummaryToJson(
  AdminOrgChannelSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'bot_id': instance.botId,
  'kind': instance.kind,
  'name': instance.name,
  'enabled': instance.enabled,
  'last_inbound_at': instance.lastInboundAt?.toIso8601String(),
  'has_error': instance.hasError,
};
