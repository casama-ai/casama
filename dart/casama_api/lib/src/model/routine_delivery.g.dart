// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routine_delivery.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RoutineDeliveryCWProxy {
  RoutineDelivery id(String id);

  RoutineDelivery routineId(String routineId);

  RoutineDelivery triggerType(String triggerType);

  RoutineDelivery eventName(String? eventName);

  RoutineDelivery status(RoutineDeliveryStatus status);

  RoutineDelivery reason(String? reason);

  RoutineDelivery runId(String? runId);

  RoutineDelivery createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `RoutineDelivery(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// RoutineDelivery(...).copyWith(id: 12, name: "My name")
  /// ```
  RoutineDelivery call({
    String id,
    String routineId,
    String triggerType,
    String? eventName,
    RoutineDeliveryStatus status,
    String? reason,
    String? runId,
    DateTime createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfRoutineDelivery.copyWith(...)` or call `instanceOfRoutineDelivery.copyWith.fieldName(value)` for a single field.
class _$RoutineDeliveryCWProxyImpl implements _$RoutineDeliveryCWProxy {
  const _$RoutineDeliveryCWProxyImpl(this._value);

  final RoutineDelivery _value;

  @override
  RoutineDelivery id(String id) => call(id: id);

  @override
  RoutineDelivery routineId(String routineId) => call(routineId: routineId);

  @override
  RoutineDelivery triggerType(String triggerType) =>
      call(triggerType: triggerType);

  @override
  RoutineDelivery eventName(String? eventName) => call(eventName: eventName);

  @override
  RoutineDelivery status(RoutineDeliveryStatus status) => call(status: status);

  @override
  RoutineDelivery reason(String? reason) => call(reason: reason);

  @override
  RoutineDelivery runId(String? runId) => call(runId: runId);

  @override
  RoutineDelivery createdAt(DateTime createdAt) => call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `RoutineDelivery(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// RoutineDelivery(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  RoutineDelivery call({
    Object? id = const $CopyWithPlaceholder(),
    Object? routineId = const $CopyWithPlaceholder(),
    Object? triggerType = const $CopyWithPlaceholder(),
    Object? eventName = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? runId = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return RoutineDelivery(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      routineId: routineId == const $CopyWithPlaceholder() || routineId == null
          ? _value.routineId
          // ignore: cast_nullable_to_non_nullable
          : routineId as String,
      triggerType:
          triggerType == const $CopyWithPlaceholder() || triggerType == null
          ? _value.triggerType
          // ignore: cast_nullable_to_non_nullable
          : triggerType as String,
      eventName: eventName == const $CopyWithPlaceholder()
          ? _value.eventName
          // ignore: cast_nullable_to_non_nullable
          : eventName as String?,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as RoutineDeliveryStatus,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String?,
      runId: runId == const $CopyWithPlaceholder()
          ? _value.runId
          // ignore: cast_nullable_to_non_nullable
          : runId as String?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $RoutineDeliveryCopyWith on RoutineDelivery {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfRoutineDelivery.copyWith(...)` or `instanceOfRoutineDelivery.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RoutineDeliveryCWProxy get copyWith => _$RoutineDeliveryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoutineDelivery _$RoutineDeliveryFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'RoutineDelivery',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'routine_id',
            'trigger_type',
            'event_name',
            'status',
            'reason',
            'run_id',
            'created_at',
          ],
        );
        final val = RoutineDelivery(
          id: $checkedConvert('id', (v) => v as String),
          routineId: $checkedConvert('routine_id', (v) => v as String),
          triggerType: $checkedConvert('trigger_type', (v) => v as String),
          eventName: $checkedConvert('event_name', (v) => v as String?),
          status: $checkedConvert(
            'status',
            (v) => $enumDecode(_$RoutineDeliveryStatusEnumMap, v),
          ),
          reason: $checkedConvert('reason', (v) => v as String?),
          runId: $checkedConvert('run_id', (v) => v as String?),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'routineId': 'routine_id',
        'triggerType': 'trigger_type',
        'eventName': 'event_name',
        'runId': 'run_id',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$RoutineDeliveryToJson(RoutineDelivery instance) =>
    <String, dynamic>{
      'id': instance.id,
      'routine_id': instance.routineId,
      'trigger_type': instance.triggerType,
      'event_name': instance.eventName,
      'status': _$RoutineDeliveryStatusEnumMap[instance.status]!,
      'reason': instance.reason,
      'run_id': instance.runId,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$RoutineDeliveryStatusEnumMap = {
  RoutineDeliveryStatus.started: 'started',
  RoutineDeliveryStatus.batched: 'batched',
  RoutineDeliveryStatus.filtered: 'filtered',
  RoutineDeliveryStatus.gateSkipped: 'gate_skipped',
  RoutineDeliveryStatus.deduped: 'deduped',
  RoutineDeliveryStatus.cooldown: 'cooldown',
  RoutineDeliveryStatus.rateLimited: 'rate_limited',
  RoutineDeliveryStatus.loopPaused: 'loop_paused',
  RoutineDeliveryStatus.dailyCap: 'daily_cap',
  RoutineDeliveryStatus.badSignature: 'bad_signature',
  RoutineDeliveryStatus.error: 'error',
  RoutineDeliveryStatus.dryRunMatch: 'dry_run_match',
  RoutineDeliveryStatus.dryRunSkip: 'dry_run_skip',
};
