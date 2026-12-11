// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_payment.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserPaymentCWProxy {
  AdminUserPayment kind(AdminUserPaymentKindEnum kind);

  AdminUserPayment at(DateTime at);

  AdminUserPayment orgId(String? orgId);

  AdminUserPayment store(String? store);

  AdminUserPayment product(String? product);

  AdminUserPayment amountUsd(num? amountUsd);

  AdminUserPayment detail(String? detail);

  AdminUserPayment sandbox(bool sandbox);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserPayment(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserPayment(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserPayment call({
    AdminUserPaymentKindEnum kind,
    DateTime at,
    String? orgId,
    String? store,
    String? product,
    num? amountUsd,
    String? detail,
    bool sandbox,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserPayment.copyWith(...)` or call `instanceOfAdminUserPayment.copyWith.fieldName(value)` for a single field.
class _$AdminUserPaymentCWProxyImpl implements _$AdminUserPaymentCWProxy {
  const _$AdminUserPaymentCWProxyImpl(this._value);

  final AdminUserPayment _value;

  @override
  AdminUserPayment kind(AdminUserPaymentKindEnum kind) => call(kind: kind);

  @override
  AdminUserPayment at(DateTime at) => call(at: at);

  @override
  AdminUserPayment orgId(String? orgId) => call(orgId: orgId);

  @override
  AdminUserPayment store(String? store) => call(store: store);

  @override
  AdminUserPayment product(String? product) => call(product: product);

  @override
  AdminUserPayment amountUsd(num? amountUsd) => call(amountUsd: amountUsd);

  @override
  AdminUserPayment detail(String? detail) => call(detail: detail);

  @override
  AdminUserPayment sandbox(bool sandbox) => call(sandbox: sandbox);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserPayment(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserPayment(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserPayment call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? at = const $CopyWithPlaceholder(),
    Object? orgId = const $CopyWithPlaceholder(),
    Object? store = const $CopyWithPlaceholder(),
    Object? product = const $CopyWithPlaceholder(),
    Object? amountUsd = const $CopyWithPlaceholder(),
    Object? detail = const $CopyWithPlaceholder(),
    Object? sandbox = const $CopyWithPlaceholder(),
  }) {
    return AdminUserPayment(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as AdminUserPaymentKindEnum,
      at: at == const $CopyWithPlaceholder() || at == null
          ? _value.at
          // ignore: cast_nullable_to_non_nullable
          : at as DateTime,
      orgId: orgId == const $CopyWithPlaceholder()
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String?,
      store: store == const $CopyWithPlaceholder()
          ? _value.store
          // ignore: cast_nullable_to_non_nullable
          : store as String?,
      product: product == const $CopyWithPlaceholder()
          ? _value.product
          // ignore: cast_nullable_to_non_nullable
          : product as String?,
      amountUsd: amountUsd == const $CopyWithPlaceholder()
          ? _value.amountUsd
          // ignore: cast_nullable_to_non_nullable
          : amountUsd as num?,
      detail: detail == const $CopyWithPlaceholder()
          ? _value.detail
          // ignore: cast_nullable_to_non_nullable
          : detail as String?,
      sandbox: sandbox == const $CopyWithPlaceholder() || sandbox == null
          ? _value.sandbox
          // ignore: cast_nullable_to_non_nullable
          : sandbox as bool,
    );
  }
}

extension $AdminUserPaymentCopyWith on AdminUserPayment {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserPayment.copyWith(...)` or `instanceOfAdminUserPayment.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserPaymentCWProxy get copyWith => _$AdminUserPaymentCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserPayment _$AdminUserPaymentFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUserPayment', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'kind',
          'at',
          'org_id',
          'store',
          'product',
          'amount_usd',
          'detail',
          'sandbox',
        ],
      );
      final val = AdminUserPayment(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$AdminUserPaymentKindEnumEnumMap, v),
        ),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
        orgId: $checkedConvert('org_id', (v) => v as String?),
        store: $checkedConvert('store', (v) => v as String?),
        product: $checkedConvert('product', (v) => v as String?),
        amountUsd: $checkedConvert('amount_usd', (v) => v as num?),
        detail: $checkedConvert('detail', (v) => v as String?),
        sandbox: $checkedConvert('sandbox', (v) => v as bool),
      );
      return val;
    }, fieldKeyMap: const {'orgId': 'org_id', 'amountUsd': 'amount_usd'});

Map<String, dynamic> _$AdminUserPaymentToJson(AdminUserPayment instance) =>
    <String, dynamic>{
      'kind': _$AdminUserPaymentKindEnumEnumMap[instance.kind]!,
      'at': instance.at.toIso8601String(),
      'org_id': instance.orgId,
      'store': instance.store,
      'product': instance.product,
      'amount_usd': instance.amountUsd,
      'detail': instance.detail,
      'sandbox': instance.sandbox,
    };

const _$AdminUserPaymentKindEnumEnumMap = {
  AdminUserPaymentKindEnum.purchase: 'purchase',
  AdminUserPaymentKindEnum.renewal: 'renewal',
  AdminUserPaymentKindEnum.refund: 'refund',
  AdminUserPaymentKindEnum.clawback: 'clawback',
  AdminUserPaymentKindEnum.cancel: 'cancel',
  AdminUserPaymentKindEnum.checkout: 'checkout',
  AdminUserPaymentKindEnum.trial: 'trial',
};
