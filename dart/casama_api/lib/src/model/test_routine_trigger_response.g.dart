// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_routine_trigger_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TestRoutineTriggerResponseCWProxy {
  TestRoutineTriggerResponse wouldFire(bool wouldFire);

  TestRoutineTriggerResponse status(RoutineDeliveryStatus status);

  TestRoutineTriggerResponse reason(String? reason);

  TestRoutineTriggerResponse gateScore(num? gateScore);

  TestRoutineTriggerResponse eventPreview(String? eventPreview);

  TestRoutineTriggerResponse runId(String? runId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TestRoutineTriggerResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TestRoutineTriggerResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  TestRoutineTriggerResponse call({
    bool wouldFire,
    RoutineDeliveryStatus status,
    String? reason,
    num? gateScore,
    String? eventPreview,
    String? runId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTestRoutineTriggerResponse.copyWith(...)` or call `instanceOfTestRoutineTriggerResponse.copyWith.fieldName(value)` for a single field.
class _$TestRoutineTriggerResponseCWProxyImpl
    implements _$TestRoutineTriggerResponseCWProxy {
  const _$TestRoutineTriggerResponseCWProxyImpl(this._value);

  final TestRoutineTriggerResponse _value;

  @override
  TestRoutineTriggerResponse wouldFire(bool wouldFire) =>
      call(wouldFire: wouldFire);

  @override
  TestRoutineTriggerResponse status(RoutineDeliveryStatus status) =>
      call(status: status);

  @override
  TestRoutineTriggerResponse reason(String? reason) => call(reason: reason);

  @override
  TestRoutineTriggerResponse gateScore(num? gateScore) =>
      call(gateScore: gateScore);

  @override
  TestRoutineTriggerResponse eventPreview(String? eventPreview) =>
      call(eventPreview: eventPreview);

  @override
  TestRoutineTriggerResponse runId(String? runId) => call(runId: runId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TestRoutineTriggerResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TestRoutineTriggerResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TestRoutineTriggerResponse call({
    Object? wouldFire = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? gateScore = const $CopyWithPlaceholder(),
    Object? eventPreview = const $CopyWithPlaceholder(),
    Object? runId = const $CopyWithPlaceholder(),
  }) {
    return TestRoutineTriggerResponse(
      wouldFire: wouldFire == const $CopyWithPlaceholder() || wouldFire == null
          ? _value.wouldFire
          // ignore: cast_nullable_to_non_nullable
          : wouldFire as bool,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as RoutineDeliveryStatus,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String?,
      gateScore: gateScore == const $CopyWithPlaceholder()
          ? _value.gateScore
          // ignore: cast_nullable_to_non_nullable
          : gateScore as num?,
      eventPreview: eventPreview == const $CopyWithPlaceholder()
          ? _value.eventPreview
          // ignore: cast_nullable_to_non_nullable
          : eventPreview as String?,
      runId: runId == const $CopyWithPlaceholder()
          ? _value.runId
          // ignore: cast_nullable_to_non_nullable
          : runId as String?,
    );
  }
}

extension $TestRoutineTriggerResponseCopyWith on TestRoutineTriggerResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTestRoutineTriggerResponse.copyWith(...)` or `instanceOfTestRoutineTriggerResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TestRoutineTriggerResponseCWProxy get copyWith =>
      _$TestRoutineTriggerResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestRoutineTriggerResponse _$TestRoutineTriggerResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'TestRoutineTriggerResponse',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['would_fire', 'status']);
    final val = TestRoutineTriggerResponse(
      wouldFire: $checkedConvert('would_fire', (v) => v as bool),
      status: $checkedConvert(
        'status',
        (v) => $enumDecode(_$RoutineDeliveryStatusEnumMap, v),
      ),
      reason: $checkedConvert('reason', (v) => v as String?),
      gateScore: $checkedConvert('gate_score', (v) => v as num?),
      eventPreview: $checkedConvert('event_preview', (v) => v as String?),
      runId: $checkedConvert('run_id', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'wouldFire': 'would_fire',
    'gateScore': 'gate_score',
    'eventPreview': 'event_preview',
    'runId': 'run_id',
  },
);

Map<String, dynamic> _$TestRoutineTriggerResponseToJson(
  TestRoutineTriggerResponse instance,
) => <String, dynamic>{
  'would_fire': instance.wouldFire,
  'status': _$RoutineDeliveryStatusEnumMap[instance.status]!,
  'reason': ?instance.reason,
  'gate_score': ?instance.gateScore,
  'event_preview': ?instance.eventPreview,
  'run_id': ?instance.runId,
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
