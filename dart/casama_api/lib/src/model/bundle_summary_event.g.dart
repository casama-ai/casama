// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bundle_summary_event.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BundleSummaryEventCWProxy {
  BundleSummaryEvent v(int v);

  BundleSummaryEvent runId(String runId);

  BundleSummaryEvent seq(int seq);

  BundleSummaryEvent ts(DateTime ts);

  BundleSummaryEvent botId(String botId);

  BundleSummaryEvent type(BundleSummaryEventTypeEnum type);

  BundleSummaryEvent payload(BundleSummaryEventPayload payload);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BundleSummaryEvent(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BundleSummaryEvent(...).copyWith(id: 12, name: "My name")
  /// ```
  BundleSummaryEvent call({
    int v,
    String runId,
    int seq,
    DateTime ts,
    String botId,
    BundleSummaryEventTypeEnum type,
    BundleSummaryEventPayload payload,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBundleSummaryEvent.copyWith(...)` or call `instanceOfBundleSummaryEvent.copyWith.fieldName(value)` for a single field.
class _$BundleSummaryEventCWProxyImpl implements _$BundleSummaryEventCWProxy {
  const _$BundleSummaryEventCWProxyImpl(this._value);

  final BundleSummaryEvent _value;

  @override
  BundleSummaryEvent v(int v) => call(v: v);

  @override
  BundleSummaryEvent runId(String runId) => call(runId: runId);

  @override
  BundleSummaryEvent seq(int seq) => call(seq: seq);

  @override
  BundleSummaryEvent ts(DateTime ts) => call(ts: ts);

  @override
  BundleSummaryEvent botId(String botId) => call(botId: botId);

  @override
  BundleSummaryEvent type(BundleSummaryEventTypeEnum type) => call(type: type);

  @override
  BundleSummaryEvent payload(BundleSummaryEventPayload payload) =>
      call(payload: payload);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BundleSummaryEvent(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BundleSummaryEvent(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BundleSummaryEvent call({
    Object? v = const $CopyWithPlaceholder(),
    Object? runId = const $CopyWithPlaceholder(),
    Object? seq = const $CopyWithPlaceholder(),
    Object? ts = const $CopyWithPlaceholder(),
    Object? botId = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
    Object? payload = const $CopyWithPlaceholder(),
  }) {
    return BundleSummaryEvent(
      v: v == const $CopyWithPlaceholder() || v == null
          ? _value.v
          // ignore: cast_nullable_to_non_nullable
          : v as int,
      runId: runId == const $CopyWithPlaceholder() || runId == null
          ? _value.runId
          // ignore: cast_nullable_to_non_nullable
          : runId as String,
      seq: seq == const $CopyWithPlaceholder() || seq == null
          ? _value.seq
          // ignore: cast_nullable_to_non_nullable
          : seq as int,
      ts: ts == const $CopyWithPlaceholder() || ts == null
          ? _value.ts
          // ignore: cast_nullable_to_non_nullable
          : ts as DateTime,
      botId: botId == const $CopyWithPlaceholder() || botId == null
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String,
      type: type == const $CopyWithPlaceholder() || type == null
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as BundleSummaryEventTypeEnum,
      payload: payload == const $CopyWithPlaceholder() || payload == null
          ? _value.payload
          // ignore: cast_nullable_to_non_nullable
          : payload as BundleSummaryEventPayload,
    );
  }
}

extension $BundleSummaryEventCopyWith on BundleSummaryEvent {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBundleSummaryEvent.copyWith(...)` or `instanceOfBundleSummaryEvent.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BundleSummaryEventCWProxy get copyWith =>
      _$BundleSummaryEventCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BundleSummaryEvent _$BundleSummaryEventFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BundleSummaryEvent', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'v',
          'run_id',
          'seq',
          'ts',
          'bot_id',
          'type',
          'payload',
        ],
      );
      final val = BundleSummaryEvent(
        v: $checkedConvert('v', (v) => (v as num).toInt()),
        runId: $checkedConvert('run_id', (v) => v as String),
        seq: $checkedConvert('seq', (v) => (v as num).toInt()),
        ts: $checkedConvert('ts', (v) => DateTime.parse(v as String)),
        botId: $checkedConvert('bot_id', (v) => v as String),
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(_$BundleSummaryEventTypeEnumEnumMap, v),
        ),
        payload: $checkedConvert(
          'payload',
          (v) => BundleSummaryEventPayload.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'runId': 'run_id', 'botId': 'bot_id'});

Map<String, dynamic> _$BundleSummaryEventToJson(BundleSummaryEvent instance) =>
    <String, dynamic>{
      'v': instance.v,
      'run_id': instance.runId,
      'seq': instance.seq,
      'ts': instance.ts.toIso8601String(),
      'bot_id': instance.botId,
      'type': _$BundleSummaryEventTypeEnumEnumMap[instance.type]!,
      'payload': instance.payload.toJson(),
    };

const _$BundleSummaryEventTypeEnumEnumMap = {
  BundleSummaryEventTypeEnum.bundlePeriodSummary: 'bundle.summary',
};
