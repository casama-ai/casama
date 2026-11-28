// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ended_rule_bundle.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EndedRuleBundleCWProxy {
  EndedRuleBundle ended(int ended);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EndedRuleBundle(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EndedRuleBundle(...).copyWith(id: 12, name: "My name")
  /// ```
  EndedRuleBundle call({int ended});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEndedRuleBundle.copyWith(...)` or call `instanceOfEndedRuleBundle.copyWith.fieldName(value)` for a single field.
class _$EndedRuleBundleCWProxyImpl implements _$EndedRuleBundleCWProxy {
  const _$EndedRuleBundleCWProxyImpl(this._value);

  final EndedRuleBundle _value;

  @override
  EndedRuleBundle ended(int ended) => call(ended: ended);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EndedRuleBundle(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EndedRuleBundle(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EndedRuleBundle call({Object? ended = const $CopyWithPlaceholder()}) {
    return EndedRuleBundle(
      ended: ended == const $CopyWithPlaceholder() || ended == null
          ? _value.ended
          // ignore: cast_nullable_to_non_nullable
          : ended as int,
    );
  }
}

extension $EndedRuleBundleCopyWith on EndedRuleBundle {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEndedRuleBundle.copyWith(...)` or `instanceOfEndedRuleBundle.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EndedRuleBundleCWProxy get copyWith => _$EndedRuleBundleCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EndedRuleBundle _$EndedRuleBundleFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EndedRuleBundle', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['ended']);
      final val = EndedRuleBundle(
        ended: $checkedConvert('ended', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$EndedRuleBundleToJson(EndedRuleBundle instance) =>
    <String, dynamic>{'ended': instance.ended};
