// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_stats.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketStatsCWProxy {
  SupportTicketStats medianFirstReplyMinutes(num? medianFirstReplyMinutes);

  SupportTicketStats medianResolutionMinutes(num? medianResolutionMinutes);

  SupportTicketStats days(List<SupportTicketStatsDaysInner> days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketStats(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketStats(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketStats call({
    num? medianFirstReplyMinutes,
    num? medianResolutionMinutes,
    List<SupportTicketStatsDaysInner> days,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketStats.copyWith(...)` or call `instanceOfSupportTicketStats.copyWith.fieldName(value)` for a single field.
class _$SupportTicketStatsCWProxyImpl implements _$SupportTicketStatsCWProxy {
  const _$SupportTicketStatsCWProxyImpl(this._value);

  final SupportTicketStats _value;

  @override
  SupportTicketStats medianFirstReplyMinutes(num? medianFirstReplyMinutes) =>
      call(medianFirstReplyMinutes: medianFirstReplyMinutes);

  @override
  SupportTicketStats medianResolutionMinutes(num? medianResolutionMinutes) =>
      call(medianResolutionMinutes: medianResolutionMinutes);

  @override
  SupportTicketStats days(List<SupportTicketStatsDaysInner> days) =>
      call(days: days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketStats(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketStats(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketStats call({
    Object? medianFirstReplyMinutes = const $CopyWithPlaceholder(),
    Object? medianResolutionMinutes = const $CopyWithPlaceholder(),
    Object? days = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketStats(
      medianFirstReplyMinutes:
          medianFirstReplyMinutes == const $CopyWithPlaceholder()
          ? _value.medianFirstReplyMinutes
          // ignore: cast_nullable_to_non_nullable
          : medianFirstReplyMinutes as num?,
      medianResolutionMinutes:
          medianResolutionMinutes == const $CopyWithPlaceholder()
          ? _value.medianResolutionMinutes
          // ignore: cast_nullable_to_non_nullable
          : medianResolutionMinutes as num?,
      days: days == const $CopyWithPlaceholder() || days == null
          ? _value.days
          // ignore: cast_nullable_to_non_nullable
          : days as List<SupportTicketStatsDaysInner>,
    );
  }
}

extension $SupportTicketStatsCopyWith on SupportTicketStats {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketStats.copyWith(...)` or `instanceOfSupportTicketStats.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketStatsCWProxy get copyWith =>
      _$SupportTicketStatsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketStats _$SupportTicketStatsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'SupportTicketStats',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'median_first_reply_minutes',
            'median_resolution_minutes',
            'days',
          ],
        );
        final val = SupportTicketStats(
          medianFirstReplyMinutes: $checkedConvert(
            'median_first_reply_minutes',
            (v) => v as num?,
          ),
          medianResolutionMinutes: $checkedConvert(
            'median_resolution_minutes',
            (v) => v as num?,
          ),
          days: $checkedConvert(
            'days',
            (v) => (v as List<dynamic>)
                .map(
                  (e) => SupportTicketStatsDaysInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'medianFirstReplyMinutes': 'median_first_reply_minutes',
        'medianResolutionMinutes': 'median_resolution_minutes',
      },
    );

Map<String, dynamic> _$SupportTicketStatsToJson(SupportTicketStats instance) =>
    <String, dynamic>{
      'median_first_reply_minutes': instance.medianFirstReplyMinutes,
      'median_resolution_minutes': instance.medianResolutionMinutes,
      'days': instance.days.map((e) => e.toJson()).toList(),
    };
