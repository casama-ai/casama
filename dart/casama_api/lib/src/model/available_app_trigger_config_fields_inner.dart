//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'available_app_trigger_config_fields_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailableAppTriggerConfigFieldsInner {
  /// Returns a new [AvailableAppTriggerConfigFieldsInner] instance.
  AvailableAppTriggerConfigFieldsInner({

    required  this.name,

    required  this.label,

    required  this.required_,

     this.placeholder,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'label',
    required: true,
    includeIfNull: false,
  )


  final String label;



  @JsonKey(
    
    name: r'required',
    required: true,
    includeIfNull: false,
  )


  final bool required_;



  @JsonKey(
    
    name: r'placeholder',
    required: false,
    includeIfNull: false,
  )


  final String? placeholder;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailableAppTriggerConfigFieldsInner &&
      other.name == name &&
      other.label == label &&
      other.required_ == required_ &&
      other.placeholder == placeholder;

    @override
    int get hashCode =>
        name.hashCode +
        label.hashCode +
        required_.hashCode +
        placeholder.hashCode;

  factory AvailableAppTriggerConfigFieldsInner.fromJson(Map<String, dynamic> json) => _$AvailableAppTriggerConfigFieldsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$AvailableAppTriggerConfigFieldsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

