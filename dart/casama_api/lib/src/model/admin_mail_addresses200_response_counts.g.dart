// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_mail_addresses200_response_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminMailAddresses200ResponseCountsCWProxy {
  AdminMailAddresses200ResponseCounts all(int all);

  AdminMailAddresses200ResponseCounts active(int active);

  AdminMailAddresses200ResponseCounts paused(int paused);

  AdminMailAddresses200ResponseCounts retired(int retired);

  AdminMailAddresses200ResponseCounts autoPaused(int autoPaused);

  AdminMailAddresses200ResponseCounts workspacePaused(int workspacePaused);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminMailAddresses200ResponseCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminMailAddresses200ResponseCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminMailAddresses200ResponseCounts call({
    int all,
    int active,
    int paused,
    int retired,
    int autoPaused,
    int workspacePaused,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminMailAddresses200ResponseCounts.copyWith(...)` or call `instanceOfAdminMailAddresses200ResponseCounts.copyWith.fieldName(value)` for a single field.
class _$AdminMailAddresses200ResponseCountsCWProxyImpl
    implements _$AdminMailAddresses200ResponseCountsCWProxy {
  const _$AdminMailAddresses200ResponseCountsCWProxyImpl(this._value);

  final AdminMailAddresses200ResponseCounts _value;

  @override
  AdminMailAddresses200ResponseCounts all(int all) => call(all: all);

  @override
  AdminMailAddresses200ResponseCounts active(int active) =>
      call(active: active);

  @override
  AdminMailAddresses200ResponseCounts paused(int paused) =>
      call(paused: paused);

  @override
  AdminMailAddresses200ResponseCounts retired(int retired) =>
      call(retired: retired);

  @override
  AdminMailAddresses200ResponseCounts autoPaused(int autoPaused) =>
      call(autoPaused: autoPaused);

  @override
  AdminMailAddresses200ResponseCounts workspacePaused(int workspacePaused) =>
      call(workspacePaused: workspacePaused);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminMailAddresses200ResponseCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminMailAddresses200ResponseCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminMailAddresses200ResponseCounts call({
    Object? all = const $CopyWithPlaceholder(),
    Object? active = const $CopyWithPlaceholder(),
    Object? paused = const $CopyWithPlaceholder(),
    Object? retired = const $CopyWithPlaceholder(),
    Object? autoPaused = const $CopyWithPlaceholder(),
    Object? workspacePaused = const $CopyWithPlaceholder(),
  }) {
    return AdminMailAddresses200ResponseCounts(
      all: all == const $CopyWithPlaceholder() || all == null
          ? _value.all
          // ignore: cast_nullable_to_non_nullable
          : all as int,
      active: active == const $CopyWithPlaceholder() || active == null
          ? _value.active
          // ignore: cast_nullable_to_non_nullable
          : active as int,
      paused: paused == const $CopyWithPlaceholder() || paused == null
          ? _value.paused
          // ignore: cast_nullable_to_non_nullable
          : paused as int,
      retired: retired == const $CopyWithPlaceholder() || retired == null
          ? _value.retired
          // ignore: cast_nullable_to_non_nullable
          : retired as int,
      autoPaused:
          autoPaused == const $CopyWithPlaceholder() || autoPaused == null
          ? _value.autoPaused
          // ignore: cast_nullable_to_non_nullable
          : autoPaused as int,
      workspacePaused:
          workspacePaused == const $CopyWithPlaceholder() ||
              workspacePaused == null
          ? _value.workspacePaused
          // ignore: cast_nullable_to_non_nullable
          : workspacePaused as int,
    );
  }
}

extension $AdminMailAddresses200ResponseCountsCopyWith
    on AdminMailAddresses200ResponseCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminMailAddresses200ResponseCounts.copyWith(...)` or `instanceOfAdminMailAddresses200ResponseCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminMailAddresses200ResponseCountsCWProxy get copyWith =>
      _$AdminMailAddresses200ResponseCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminMailAddresses200ResponseCounts
_$AdminMailAddresses200ResponseCountsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminMailAddresses200ResponseCounts',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'all',
            'active',
            'paused',
            'retired',
            'auto_paused',
            'workspace_paused',
          ],
        );
        final val = AdminMailAddresses200ResponseCounts(
          all: $checkedConvert('all', (v) => (v as num).toInt()),
          active: $checkedConvert('active', (v) => (v as num).toInt()),
          paused: $checkedConvert('paused', (v) => (v as num).toInt()),
          retired: $checkedConvert('retired', (v) => (v as num).toInt()),
          autoPaused: $checkedConvert('auto_paused', (v) => (v as num).toInt()),
          workspacePaused: $checkedConvert(
            'workspace_paused',
            (v) => (v as num).toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'autoPaused': 'auto_paused',
        'workspacePaused': 'workspace_paused',
      },
    );

Map<String, dynamic> _$AdminMailAddresses200ResponseCountsToJson(
  AdminMailAddresses200ResponseCounts instance,
) => <String, dynamic>{
  'all': instance.all,
  'active': instance.active,
  'paused': instance.paused,
  'retired': instance.retired,
  'auto_paused': instance.autoPaused,
  'workspace_paused': instance.workspacePaused,
};
