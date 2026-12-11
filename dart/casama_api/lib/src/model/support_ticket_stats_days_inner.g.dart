// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_stats_days_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketStatsDaysInnerCWProxy {
  SupportTicketStatsDaysInner day(String day);

  SupportTicketStatsDaysInner opened(int opened);

  SupportTicketStatsDaysInner closed(int closed);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketStatsDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketStatsDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketStatsDaysInner call({String day, int opened, int closed});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketStatsDaysInner.copyWith(...)` or call `instanceOfSupportTicketStatsDaysInner.copyWith.fieldName(value)` for a single field.
class _$SupportTicketStatsDaysInnerCWProxyImpl
    implements _$SupportTicketStatsDaysInnerCWProxy {
  const _$SupportTicketStatsDaysInnerCWProxyImpl(this._value);

  final SupportTicketStatsDaysInner _value;

  @override
  SupportTicketStatsDaysInner day(String day) => call(day: day);

  @override
  SupportTicketStatsDaysInner opened(int opened) => call(opened: opened);

  @override
  SupportTicketStatsDaysInner closed(int closed) => call(closed: closed);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketStatsDaysInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketStatsDaysInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketStatsDaysInner call({
    Object? day = const $CopyWithPlaceholder(),
    Object? opened = const $CopyWithPlaceholder(),
    Object? closed = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketStatsDaysInner(
      day: day == const $CopyWithPlaceholder() || day == null
          ? _value.day
          // ignore: cast_nullable_to_non_nullable
          : day as String,
      opened: opened == const $CopyWithPlaceholder() || opened == null
          ? _value.opened
          // ignore: cast_nullable_to_non_nullable
          : opened as int,
      closed: closed == const $CopyWithPlaceholder() || closed == null
          ? _value.closed
          // ignore: cast_nullable_to_non_nullable
          : closed as int,
    );
  }
}

extension $SupportTicketStatsDaysInnerCopyWith on SupportTicketStatsDaysInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketStatsDaysInner.copyWith(...)` or `instanceOfSupportTicketStatsDaysInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketStatsDaysInnerCWProxy get copyWith =>
      _$SupportTicketStatsDaysInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketStatsDaysInner _$SupportTicketStatsDaysInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SupportTicketStatsDaysInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['day', 'opened', 'closed']);
  final val = SupportTicketStatsDaysInner(
    day: $checkedConvert('day', (v) => v as String),
    opened: $checkedConvert('opened', (v) => (v as num).toInt()),
    closed: $checkedConvert('closed', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$SupportTicketStatsDaysInnerToJson(
  SupportTicketStatsDaysInner instance,
) => <String, dynamic>{
  'day': instance.day,
  'opened': instance.opened,
  'closed': instance.closed,
};
