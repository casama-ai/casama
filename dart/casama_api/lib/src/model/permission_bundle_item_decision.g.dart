// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_bundle_item_decision.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PermissionBundleItemDecisionCWProxy {
  PermissionBundleItemDecision matchKind(
    PermissionBundleItemDecisionMatchKindEnum matchKind,
  );

  PermissionBundleItemDecision matchValue(String matchValue);

  PermissionBundleItemDecision target(ActionRuleTarget? target);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PermissionBundleItemDecision(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PermissionBundleItemDecision(...).copyWith(id: 12, name: "My name")
  /// ```
  PermissionBundleItemDecision call({
    PermissionBundleItemDecisionMatchKindEnum matchKind,
    String matchValue,
    ActionRuleTarget? target,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPermissionBundleItemDecision.copyWith(...)` or call `instanceOfPermissionBundleItemDecision.copyWith.fieldName(value)` for a single field.
class _$PermissionBundleItemDecisionCWProxyImpl
    implements _$PermissionBundleItemDecisionCWProxy {
  const _$PermissionBundleItemDecisionCWProxyImpl(this._value);

  final PermissionBundleItemDecision _value;

  @override
  PermissionBundleItemDecision matchKind(
    PermissionBundleItemDecisionMatchKindEnum matchKind,
  ) => call(matchKind: matchKind);

  @override
  PermissionBundleItemDecision matchValue(String matchValue) =>
      call(matchValue: matchValue);

  @override
  PermissionBundleItemDecision target(ActionRuleTarget? target) =>
      call(target: target);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PermissionBundleItemDecision(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PermissionBundleItemDecision(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PermissionBundleItemDecision call({
    Object? matchKind = const $CopyWithPlaceholder(),
    Object? matchValue = const $CopyWithPlaceholder(),
    Object? target = const $CopyWithPlaceholder(),
  }) {
    return PermissionBundleItemDecision(
      matchKind: matchKind == const $CopyWithPlaceholder() || matchKind == null
          ? _value.matchKind
          // ignore: cast_nullable_to_non_nullable
          : matchKind as PermissionBundleItemDecisionMatchKindEnum,
      matchValue:
          matchValue == const $CopyWithPlaceholder() || matchValue == null
          ? _value.matchValue
          // ignore: cast_nullable_to_non_nullable
          : matchValue as String,
      target: target == const $CopyWithPlaceholder()
          ? _value.target
          // ignore: cast_nullable_to_non_nullable
          : target as ActionRuleTarget?,
    );
  }
}

extension $PermissionBundleItemDecisionCopyWith
    on PermissionBundleItemDecision {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPermissionBundleItemDecision.copyWith(...)` or `instanceOfPermissionBundleItemDecision.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PermissionBundleItemDecisionCWProxy get copyWith =>
      _$PermissionBundleItemDecisionCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PermissionBundleItemDecision _$PermissionBundleItemDecisionFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PermissionBundleItemDecision', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['match_kind', 'match_value']);
  final val = PermissionBundleItemDecision(
    matchKind: $checkedConvert(
      'match_kind',
      (v) => $enumDecode(_$PermissionBundleItemDecisionMatchKindEnumEnumMap, v),
    ),
    matchValue: $checkedConvert('match_value', (v) => v as String),
    target: $checkedConvert(
      'target',
      (v) => v == null
          ? null
          : ActionRuleTarget.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
}, fieldKeyMap: const {'matchKind': 'match_kind', 'matchValue': 'match_value'});

Map<String, dynamic> _$PermissionBundleItemDecisionToJson(
  PermissionBundleItemDecision instance,
) => <String, dynamic>{
  'match_kind':
      _$PermissionBundleItemDecisionMatchKindEnumEnumMap[instance.matchKind]!,
  'match_value': instance.matchValue,
  'target': ?instance.target?.toJson(),
};

const _$PermissionBundleItemDecisionMatchKindEnumEnumMap = {
  PermissionBundleItemDecisionMatchKindEnum.tool: 'tool',
  PermissionBundleItemDecisionMatchKindEnum.group: 'group',
  PermissionBundleItemDecisionMatchKindEnum.category: 'category',
};
