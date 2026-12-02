//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'available_app_trigger_accounts_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailableAppTriggerAccountsInner {
  /// Returns a new [AvailableAppTriggerAccountsInner] instance.
  AvailableAppTriggerAccountsInner({

    required  this.id,

    required  this.label,

    required  this.accountIdentifier,

    required  this.isDefault,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: true,
  )


  final String? label;



  @JsonKey(
    
    name: r'account_identifier',
    required: true,
    includeIfNull: true,
  )


  final String? accountIdentifier;



  @JsonKey(
    
    name: r'is_default',
    required: true,
    includeIfNull: false,
  )


  final bool isDefault;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailableAppTriggerAccountsInner &&
      other.id == id &&
      other.label == label &&
      other.accountIdentifier == accountIdentifier &&
      other.isDefault == isDefault;

    @override
    int get hashCode =>
        id.hashCode +
        (label == null ? 0 : label.hashCode) +
        (accountIdentifier == null ? 0 : accountIdentifier.hashCode) +
        isDefault.hashCode;

  factory AvailableAppTriggerAccountsInner.fromJson(Map<String, dynamic> json) => _$AvailableAppTriggerAccountsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$AvailableAppTriggerAccountsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

