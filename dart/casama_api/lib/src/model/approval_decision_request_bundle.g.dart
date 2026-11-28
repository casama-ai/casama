// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_decision_request_bundle.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApprovalDecisionRequestBundleCWProxy {
  ApprovalDecisionRequestBundle until(DateTime? until);

  ApprovalDecisionRequestBundle items(
    List<PermissionBundleItemDecision>? items,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApprovalDecisionRequestBundle(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApprovalDecisionRequestBundle(...).copyWith(id: 12, name: "My name")
  /// ```
  ApprovalDecisionRequestBundle call({
    DateTime? until,
    List<PermissionBundleItemDecision>? items,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfApprovalDecisionRequestBundle.copyWith(...)` or call `instanceOfApprovalDecisionRequestBundle.copyWith.fieldName(value)` for a single field.
class _$ApprovalDecisionRequestBundleCWProxyImpl
    implements _$ApprovalDecisionRequestBundleCWProxy {
  const _$ApprovalDecisionRequestBundleCWProxyImpl(this._value);

  final ApprovalDecisionRequestBundle _value;

  @override
  ApprovalDecisionRequestBundle until(DateTime? until) => call(until: until);

  @override
  ApprovalDecisionRequestBundle items(
    List<PermissionBundleItemDecision>? items,
  ) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApprovalDecisionRequestBundle(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApprovalDecisionRequestBundle(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ApprovalDecisionRequestBundle call({
    Object? until = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return ApprovalDecisionRequestBundle(
      until: until == const $CopyWithPlaceholder()
          ? _value.until
          // ignore: cast_nullable_to_non_nullable
          : until as DateTime?,
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<PermissionBundleItemDecision>?,
    );
  }
}

extension $ApprovalDecisionRequestBundleCopyWith
    on ApprovalDecisionRequestBundle {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfApprovalDecisionRequestBundle.copyWith(...)` or `instanceOfApprovalDecisionRequestBundle.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApprovalDecisionRequestBundleCWProxy get copyWith =>
      _$ApprovalDecisionRequestBundleCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApprovalDecisionRequestBundle _$ApprovalDecisionRequestBundleFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ApprovalDecisionRequestBundle', json, ($checkedConvert) {
  final val = ApprovalDecisionRequestBundle(
    until: $checkedConvert(
      'until',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => PermissionBundleItemDecision.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ApprovalDecisionRequestBundleToJson(
  ApprovalDecisionRequestBundle instance,
) => <String, dynamic>{
  'until': ?instance.until?.toIso8601String(),
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
};
