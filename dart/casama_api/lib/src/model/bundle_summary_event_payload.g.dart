// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bundle_summary_event_payload.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BundleSummaryEventPayloadCWProxy {
  BundleSummaryEventPayload stepsDone(int stepsDone);

  BundleSummaryEventPayload stepsWaited(int stepsWaited);

  BundleSummaryEventPayload doneItems(List<String> doneItems);

  BundleSummaryEventPayload waitedItems(
    List<BundleSummaryEventPayloadWaitedItemsInner> waitedItems,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BundleSummaryEventPayload(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BundleSummaryEventPayload(...).copyWith(id: 12, name: "My name")
  /// ```
  BundleSummaryEventPayload call({
    int stepsDone,
    int stepsWaited,
    List<String> doneItems,
    List<BundleSummaryEventPayloadWaitedItemsInner> waitedItems,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBundleSummaryEventPayload.copyWith(...)` or call `instanceOfBundleSummaryEventPayload.copyWith.fieldName(value)` for a single field.
class _$BundleSummaryEventPayloadCWProxyImpl
    implements _$BundleSummaryEventPayloadCWProxy {
  const _$BundleSummaryEventPayloadCWProxyImpl(this._value);

  final BundleSummaryEventPayload _value;

  @override
  BundleSummaryEventPayload stepsDone(int stepsDone) =>
      call(stepsDone: stepsDone);

  @override
  BundleSummaryEventPayload stepsWaited(int stepsWaited) =>
      call(stepsWaited: stepsWaited);

  @override
  BundleSummaryEventPayload doneItems(List<String> doneItems) =>
      call(doneItems: doneItems);

  @override
  BundleSummaryEventPayload waitedItems(
    List<BundleSummaryEventPayloadWaitedItemsInner> waitedItems,
  ) => call(waitedItems: waitedItems);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BundleSummaryEventPayload(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BundleSummaryEventPayload(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BundleSummaryEventPayload call({
    Object? stepsDone = const $CopyWithPlaceholder(),
    Object? stepsWaited = const $CopyWithPlaceholder(),
    Object? doneItems = const $CopyWithPlaceholder(),
    Object? waitedItems = const $CopyWithPlaceholder(),
  }) {
    return BundleSummaryEventPayload(
      stepsDone: stepsDone == const $CopyWithPlaceholder() || stepsDone == null
          ? _value.stepsDone
          // ignore: cast_nullable_to_non_nullable
          : stepsDone as int,
      stepsWaited:
          stepsWaited == const $CopyWithPlaceholder() || stepsWaited == null
          ? _value.stepsWaited
          // ignore: cast_nullable_to_non_nullable
          : stepsWaited as int,
      doneItems: doneItems == const $CopyWithPlaceholder() || doneItems == null
          ? _value.doneItems
          // ignore: cast_nullable_to_non_nullable
          : doneItems as List<String>,
      waitedItems:
          waitedItems == const $CopyWithPlaceholder() || waitedItems == null
          ? _value.waitedItems
          // ignore: cast_nullable_to_non_nullable
          : waitedItems as List<BundleSummaryEventPayloadWaitedItemsInner>,
    );
  }
}

extension $BundleSummaryEventPayloadCopyWith on BundleSummaryEventPayload {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBundleSummaryEventPayload.copyWith(...)` or `instanceOfBundleSummaryEventPayload.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BundleSummaryEventPayloadCWProxy get copyWith =>
      _$BundleSummaryEventPayloadCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BundleSummaryEventPayload _$BundleSummaryEventPayloadFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'BundleSummaryEventPayload',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'steps_done',
        'steps_waited',
        'done_items',
        'waited_items',
      ],
    );
    final val = BundleSummaryEventPayload(
      stepsDone: $checkedConvert('steps_done', (v) => (v as num).toInt()),
      stepsWaited: $checkedConvert('steps_waited', (v) => (v as num).toInt()),
      doneItems: $checkedConvert(
        'done_items',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      waitedItems: $checkedConvert(
        'waited_items',
        (v) => (v as List<dynamic>)
            .map(
              (e) => BundleSummaryEventPayloadWaitedItemsInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'stepsDone': 'steps_done',
    'stepsWaited': 'steps_waited',
    'doneItems': 'done_items',
    'waitedItems': 'waited_items',
  },
);

Map<String, dynamic> _$BundleSummaryEventPayloadToJson(
  BundleSummaryEventPayload instance,
) => <String, dynamic>{
  'steps_done': instance.stepsDone,
  'steps_waited': instance.stepsWaited,
  'done_items': instance.doneItems,
  'waited_items': instance.waitedItems.map((e) => e.toJson()).toList(),
};
