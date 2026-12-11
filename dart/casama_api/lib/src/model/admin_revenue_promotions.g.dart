// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_promotions.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenuePromotionsCWProxy {
  AdminRevenuePromotions codes(List<AdminRevenueCode> codes);

  AdminRevenuePromotions compsStarted(int compsStarted);

  AdminRevenuePromotions compsPaid(int compsPaid);

  AdminRevenuePromotions resets(List<AdminRevenueReset> resets);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenuePromotions(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenuePromotions(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenuePromotions call({
    List<AdminRevenueCode> codes,
    int compsStarted,
    int compsPaid,
    List<AdminRevenueReset> resets,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenuePromotions.copyWith(...)` or call `instanceOfAdminRevenuePromotions.copyWith.fieldName(value)` for a single field.
class _$AdminRevenuePromotionsCWProxyImpl
    implements _$AdminRevenuePromotionsCWProxy {
  const _$AdminRevenuePromotionsCWProxyImpl(this._value);

  final AdminRevenuePromotions _value;

  @override
  AdminRevenuePromotions codes(List<AdminRevenueCode> codes) =>
      call(codes: codes);

  @override
  AdminRevenuePromotions compsStarted(int compsStarted) =>
      call(compsStarted: compsStarted);

  @override
  AdminRevenuePromotions compsPaid(int compsPaid) => call(compsPaid: compsPaid);

  @override
  AdminRevenuePromotions resets(List<AdminRevenueReset> resets) =>
      call(resets: resets);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenuePromotions(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenuePromotions(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenuePromotions call({
    Object? codes = const $CopyWithPlaceholder(),
    Object? compsStarted = const $CopyWithPlaceholder(),
    Object? compsPaid = const $CopyWithPlaceholder(),
    Object? resets = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenuePromotions(
      codes: codes == const $CopyWithPlaceholder() || codes == null
          ? _value.codes
          // ignore: cast_nullable_to_non_nullable
          : codes as List<AdminRevenueCode>,
      compsStarted:
          compsStarted == const $CopyWithPlaceholder() || compsStarted == null
          ? _value.compsStarted
          // ignore: cast_nullable_to_non_nullable
          : compsStarted as int,
      compsPaid: compsPaid == const $CopyWithPlaceholder() || compsPaid == null
          ? _value.compsPaid
          // ignore: cast_nullable_to_non_nullable
          : compsPaid as int,
      resets: resets == const $CopyWithPlaceholder() || resets == null
          ? _value.resets
          // ignore: cast_nullable_to_non_nullable
          : resets as List<AdminRevenueReset>,
    );
  }
}

extension $AdminRevenuePromotionsCopyWith on AdminRevenuePromotions {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenuePromotions.copyWith(...)` or `instanceOfAdminRevenuePromotions.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenuePromotionsCWProxy get copyWith =>
      _$AdminRevenuePromotionsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenuePromotions _$AdminRevenuePromotionsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminRevenuePromotions',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['codes', 'comps_started', 'comps_paid', 'resets'],
    );
    final val = AdminRevenuePromotions(
      codes: $checkedConvert(
        'codes',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenueCode.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      compsStarted: $checkedConvert('comps_started', (v) => (v as num).toInt()),
      compsPaid: $checkedConvert('comps_paid', (v) => (v as num).toInt()),
      resets: $checkedConvert(
        'resets',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenueReset.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'compsStarted': 'comps_started',
    'compsPaid': 'comps_paid',
  },
);

Map<String, dynamic> _$AdminRevenuePromotionsToJson(
  AdminRevenuePromotions instance,
) => <String, dynamic>{
  'codes': instance.codes.map((e) => e.toJson()).toList(),
  'comps_started': instance.compsStarted,
  'comps_paid': instance.compsPaid,
  'resets': instance.resets.map((e) => e.toJson()).toList(),
};
