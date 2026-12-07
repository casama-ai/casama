// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wipe_user_result_store_plans_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WipeUserResultStorePlansInnerCWProxy {
  WipeUserResultStorePlansInner source_(String source_);

  WipeUserResultStorePlansInner plan(String plan);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WipeUserResultStorePlansInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WipeUserResultStorePlansInner(...).copyWith(id: 12, name: "My name")
  /// ```
  WipeUserResultStorePlansInner call({String source_, String plan});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWipeUserResultStorePlansInner.copyWith(...)` or call `instanceOfWipeUserResultStorePlansInner.copyWith.fieldName(value)` for a single field.
class _$WipeUserResultStorePlansInnerCWProxyImpl
    implements _$WipeUserResultStorePlansInnerCWProxy {
  const _$WipeUserResultStorePlansInnerCWProxyImpl(this._value);

  final WipeUserResultStorePlansInner _value;

  @override
  WipeUserResultStorePlansInner source_(String source_) =>
      call(source_: source_);

  @override
  WipeUserResultStorePlansInner plan(String plan) => call(plan: plan);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WipeUserResultStorePlansInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WipeUserResultStorePlansInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WipeUserResultStorePlansInner call({
    Object? source_ = const $CopyWithPlaceholder(),
    Object? plan = const $CopyWithPlaceholder(),
  }) {
    return WipeUserResultStorePlansInner(
      source_: source_ == const $CopyWithPlaceholder() || source_ == null
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as String,
      plan: plan == const $CopyWithPlaceholder() || plan == null
          ? _value.plan
          // ignore: cast_nullable_to_non_nullable
          : plan as String,
    );
  }
}

extension $WipeUserResultStorePlansInnerCopyWith
    on WipeUserResultStorePlansInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWipeUserResultStorePlansInner.copyWith(...)` or `instanceOfWipeUserResultStorePlansInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WipeUserResultStorePlansInnerCWProxy get copyWith =>
      _$WipeUserResultStorePlansInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WipeUserResultStorePlansInner _$WipeUserResultStorePlansInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('WipeUserResultStorePlansInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['source', 'plan']);
  final val = WipeUserResultStorePlansInner(
    source_: $checkedConvert('source', (v) => v as String),
    plan: $checkedConvert('plan', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$WipeUserResultStorePlansInnerToJson(
  WipeUserResultStorePlansInner instance,
) => <String, dynamic>{'source': instance.source_, 'plan': instance.plan};
