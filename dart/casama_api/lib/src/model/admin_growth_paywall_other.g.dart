// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_growth_paywall_other.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminGrowthPaywallOtherCWProxy {
  AdminGrowthPaywallOther views(int views);

  AdminGrowthPaywallOther checkouts(int checkouts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthPaywallOther(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthPaywallOther(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminGrowthPaywallOther call({int views, int checkouts});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminGrowthPaywallOther.copyWith(...)` or call `instanceOfAdminGrowthPaywallOther.copyWith.fieldName(value)` for a single field.
class _$AdminGrowthPaywallOtherCWProxyImpl
    implements _$AdminGrowthPaywallOtherCWProxy {
  const _$AdminGrowthPaywallOtherCWProxyImpl(this._value);

  final AdminGrowthPaywallOther _value;

  @override
  AdminGrowthPaywallOther views(int views) => call(views: views);

  @override
  AdminGrowthPaywallOther checkouts(int checkouts) =>
      call(checkouts: checkouts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthPaywallOther(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthPaywallOther(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminGrowthPaywallOther call({
    Object? views = const $CopyWithPlaceholder(),
    Object? checkouts = const $CopyWithPlaceholder(),
  }) {
    return AdminGrowthPaywallOther(
      views: views == const $CopyWithPlaceholder() || views == null
          ? _value.views
          // ignore: cast_nullable_to_non_nullable
          : views as int,
      checkouts: checkouts == const $CopyWithPlaceholder() || checkouts == null
          ? _value.checkouts
          // ignore: cast_nullable_to_non_nullable
          : checkouts as int,
    );
  }
}

extension $AdminGrowthPaywallOtherCopyWith on AdminGrowthPaywallOther {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminGrowthPaywallOther.copyWith(...)` or `instanceOfAdminGrowthPaywallOther.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminGrowthPaywallOtherCWProxy get copyWith =>
      _$AdminGrowthPaywallOtherCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminGrowthPaywallOther _$AdminGrowthPaywallOtherFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminGrowthPaywallOther', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['views', 'checkouts']);
  final val = AdminGrowthPaywallOther(
    views: $checkedConvert('views', (v) => (v as num).toInt()),
    checkouts: $checkedConvert('checkouts', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminGrowthPaywallOtherToJson(
  AdminGrowthPaywallOther instance,
) => <String, dynamic>{
  'views': instance.views,
  'checkouts': instance.checkouts,
};
