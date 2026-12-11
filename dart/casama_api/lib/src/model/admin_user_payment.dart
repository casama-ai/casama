//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_payment.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserPayment {
  /// Returns a new [AdminUserPayment] instance.
  AdminUserPayment({

    required  this.kind,

    required  this.at,

    required  this.orgId,

    required  this.store,

    required  this.product,

    required  this.amountUsd,

    required  this.detail,

    required  this.sandbox,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final AdminUserPaymentKindEnum kind;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'org_id',
    required: true,
    includeIfNull: true,
  )


  final String? orgId;



  @JsonKey(
    
    name: r'store',
    required: true,
    includeIfNull: true,
  )


  final String? store;



  @JsonKey(
    
    name: r'product',
    required: true,
    includeIfNull: true,
  )


  final String? product;



  @JsonKey(
    
    name: r'amount_usd',
    required: true,
    includeIfNull: true,
  )


  final num? amountUsd;



  @JsonKey(
    
    name: r'detail',
    required: true,
    includeIfNull: true,
  )


  final String? detail;



  @JsonKey(
    
    name: r'sandbox',
    required: true,
    includeIfNull: false,
  )


  final bool sandbox;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserPayment &&
      other.kind == kind &&
      other.at == at &&
      other.orgId == orgId &&
      other.store == store &&
      other.product == product &&
      other.amountUsd == amountUsd &&
      other.detail == detail &&
      other.sandbox == sandbox;

    @override
    int get hashCode =>
        kind.hashCode +
        at.hashCode +
        (orgId == null ? 0 : orgId.hashCode) +
        (store == null ? 0 : store.hashCode) +
        (product == null ? 0 : product.hashCode) +
        (amountUsd == null ? 0 : amountUsd.hashCode) +
        (detail == null ? 0 : detail.hashCode) +
        sandbox.hashCode;

  factory AdminUserPayment.fromJson(Map<String, dynamic> json) => _$AdminUserPaymentFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserPaymentToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AdminUserPaymentKindEnum {
@JsonValue(r'purchase')
purchase(r'purchase'),
@JsonValue(r'renewal')
renewal(r'renewal'),
@JsonValue(r'refund')
refund(r'refund'),
@JsonValue(r'clawback')
clawback(r'clawback'),
@JsonValue(r'cancel')
cancel(r'cancel'),
@JsonValue(r'checkout')
checkout(r'checkout'),
@JsonValue(r'trial')
trial(r'trial');

const AdminUserPaymentKindEnum(this.value);

final String value;

@override
String toString() => value;
}


