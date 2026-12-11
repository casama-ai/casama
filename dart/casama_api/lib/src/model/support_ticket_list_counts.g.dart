// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_list_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketListCountsCWProxy {
  SupportTicketListCounts open(int open);

  SupportTicketListCounts closed(int closed);

  SupportTicketListCounts all(int all);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketListCounts call({int open, int closed, int all});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketListCounts.copyWith(...)` or call `instanceOfSupportTicketListCounts.copyWith.fieldName(value)` for a single field.
class _$SupportTicketListCountsCWProxyImpl
    implements _$SupportTicketListCountsCWProxy {
  const _$SupportTicketListCountsCWProxyImpl(this._value);

  final SupportTicketListCounts _value;

  @override
  SupportTicketListCounts open(int open) => call(open: open);

  @override
  SupportTicketListCounts closed(int closed) => call(closed: closed);

  @override
  SupportTicketListCounts all(int all) => call(all: all);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketListCounts call({
    Object? open = const $CopyWithPlaceholder(),
    Object? closed = const $CopyWithPlaceholder(),
    Object? all = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketListCounts(
      open: open == const $CopyWithPlaceholder() || open == null
          ? _value.open
          // ignore: cast_nullable_to_non_nullable
          : open as int,
      closed: closed == const $CopyWithPlaceholder() || closed == null
          ? _value.closed
          // ignore: cast_nullable_to_non_nullable
          : closed as int,
      all: all == const $CopyWithPlaceholder() || all == null
          ? _value.all
          // ignore: cast_nullable_to_non_nullable
          : all as int,
    );
  }
}

extension $SupportTicketListCountsCopyWith on SupportTicketListCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketListCounts.copyWith(...)` or `instanceOfSupportTicketListCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketListCountsCWProxy get copyWith =>
      _$SupportTicketListCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketListCounts _$SupportTicketListCountsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SupportTicketListCounts', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['open', 'closed', 'all']);
  final val = SupportTicketListCounts(
    open: $checkedConvert('open', (v) => (v as num).toInt()),
    closed: $checkedConvert('closed', (v) => (v as num).toInt()),
    all: $checkedConvert('all', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$SupportTicketListCountsToJson(
  SupportTicketListCounts instance,
) => <String, dynamic>{
  'open': instance.open,
  'closed': instance.closed,
  'all': instance.all,
};
