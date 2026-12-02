// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_match_rule.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EventMatchRuleCWProxy {
  EventMatchRule path(String path);

  EventMatchRule op(EventMatchRuleOpEnum op);

  EventMatchRule value(Object? value);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EventMatchRule(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EventMatchRule(...).copyWith(id: 12, name: "My name")
  /// ```
  EventMatchRule call({String path, EventMatchRuleOpEnum op, Object? value});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEventMatchRule.copyWith(...)` or call `instanceOfEventMatchRule.copyWith.fieldName(value)` for a single field.
class _$EventMatchRuleCWProxyImpl implements _$EventMatchRuleCWProxy {
  const _$EventMatchRuleCWProxyImpl(this._value);

  final EventMatchRule _value;

  @override
  EventMatchRule path(String path) => call(path: path);

  @override
  EventMatchRule op(EventMatchRuleOpEnum op) => call(op: op);

  @override
  EventMatchRule value(Object? value) => call(value: value);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EventMatchRule(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EventMatchRule(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EventMatchRule call({
    Object? path = const $CopyWithPlaceholder(),
    Object? op = const $CopyWithPlaceholder(),
    Object? value = const $CopyWithPlaceholder(),
  }) {
    return EventMatchRule(
      path: path == const $CopyWithPlaceholder() || path == null
          ? _value.path
          // ignore: cast_nullable_to_non_nullable
          : path as String,
      op: op == const $CopyWithPlaceholder() || op == null
          ? _value.op
          // ignore: cast_nullable_to_non_nullable
          : op as EventMatchRuleOpEnum,
      value: value == const $CopyWithPlaceholder()
          ? _value.value
          // ignore: cast_nullable_to_non_nullable
          : value as Object?,
    );
  }
}

extension $EventMatchRuleCopyWith on EventMatchRule {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEventMatchRule.copyWith(...)` or `instanceOfEventMatchRule.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EventMatchRuleCWProxy get copyWith => _$EventMatchRuleCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventMatchRule _$EventMatchRuleFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EventMatchRule', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['path', 'op']);
      final val = EventMatchRule(
        path: $checkedConvert('path', (v) => v as String),
        op: $checkedConvert(
          'op',
          (v) => $enumDecode(_$EventMatchRuleOpEnumEnumMap, v),
        ),
        value: $checkedConvert('value', (v) => v),
      );
      return val;
    });

Map<String, dynamic> _$EventMatchRuleToJson(EventMatchRule instance) =>
    <String, dynamic>{
      'path': instance.path,
      'op': _$EventMatchRuleOpEnumEnumMap[instance.op]!,
      'value': ?instance.value,
    };

const _$EventMatchRuleOpEnumEnumMap = {
  EventMatchRuleOpEnum.eq: 'eq',
  EventMatchRuleOpEnum.neq: 'neq',
  EventMatchRuleOpEnum.contains: 'contains',
  EventMatchRuleOpEnum.notContains: 'not_contains',
  EventMatchRuleOpEnum.in_: 'in',
  EventMatchRuleOpEnum.exists: 'exists',
  EventMatchRuleOpEnum.gt: 'gt',
  EventMatchRuleOpEnum.lt: 'lt',
};
