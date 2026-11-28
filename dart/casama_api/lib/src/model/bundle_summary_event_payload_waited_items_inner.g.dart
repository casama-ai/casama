// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bundle_summary_event_payload_waited_items_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BundleSummaryEventPayloadWaitedItemsInnerCWProxy {
  BundleSummaryEventPayloadWaitedItemsInner approvalId(String approvalId);

  BundleSummaryEventPayloadWaitedItemsInner tool(String tool);

  BundleSummaryEventPayloadWaitedItemsInner summary(String summary);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BundleSummaryEventPayloadWaitedItemsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BundleSummaryEventPayloadWaitedItemsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  BundleSummaryEventPayloadWaitedItemsInner call({
    String approvalId,
    String tool,
    String summary,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBundleSummaryEventPayloadWaitedItemsInner.copyWith(...)` or call `instanceOfBundleSummaryEventPayloadWaitedItemsInner.copyWith.fieldName(value)` for a single field.
class _$BundleSummaryEventPayloadWaitedItemsInnerCWProxyImpl
    implements _$BundleSummaryEventPayloadWaitedItemsInnerCWProxy {
  const _$BundleSummaryEventPayloadWaitedItemsInnerCWProxyImpl(this._value);

  final BundleSummaryEventPayloadWaitedItemsInner _value;

  @override
  BundleSummaryEventPayloadWaitedItemsInner approvalId(String approvalId) =>
      call(approvalId: approvalId);

  @override
  BundleSummaryEventPayloadWaitedItemsInner tool(String tool) =>
      call(tool: tool);

  @override
  BundleSummaryEventPayloadWaitedItemsInner summary(String summary) =>
      call(summary: summary);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BundleSummaryEventPayloadWaitedItemsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BundleSummaryEventPayloadWaitedItemsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BundleSummaryEventPayloadWaitedItemsInner call({
    Object? approvalId = const $CopyWithPlaceholder(),
    Object? tool = const $CopyWithPlaceholder(),
    Object? summary = const $CopyWithPlaceholder(),
  }) {
    return BundleSummaryEventPayloadWaitedItemsInner(
      approvalId:
          approvalId == const $CopyWithPlaceholder() || approvalId == null
          ? _value.approvalId
          // ignore: cast_nullable_to_non_nullable
          : approvalId as String,
      tool: tool == const $CopyWithPlaceholder() || tool == null
          ? _value.tool
          // ignore: cast_nullable_to_non_nullable
          : tool as String,
      summary: summary == const $CopyWithPlaceholder() || summary == null
          ? _value.summary
          // ignore: cast_nullable_to_non_nullable
          : summary as String,
    );
  }
}

extension $BundleSummaryEventPayloadWaitedItemsInnerCopyWith
    on BundleSummaryEventPayloadWaitedItemsInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBundleSummaryEventPayloadWaitedItemsInner.copyWith(...)` or `instanceOfBundleSummaryEventPayloadWaitedItemsInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BundleSummaryEventPayloadWaitedItemsInnerCWProxy get copyWith =>
      _$BundleSummaryEventPayloadWaitedItemsInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BundleSummaryEventPayloadWaitedItemsInner
_$BundleSummaryEventPayloadWaitedItemsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BundleSummaryEventPayloadWaitedItemsInner', json, (
  $checkedConvert,
) {
  $checkKeys(json, requiredKeys: const ['approval_id', 'tool', 'summary']);
  final val = BundleSummaryEventPayloadWaitedItemsInner(
    approvalId: $checkedConvert('approval_id', (v) => v as String),
    tool: $checkedConvert('tool', (v) => v as String),
    summary: $checkedConvert('summary', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'approvalId': 'approval_id'});

Map<String, dynamic> _$BundleSummaryEventPayloadWaitedItemsInnerToJson(
  BundleSummaryEventPayloadWaitedItemsInner instance,
) => <String, dynamic>{
  'approval_id': instance.approvalId,
  'tool': instance.tool,
  'summary': instance.summary,
};
