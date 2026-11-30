//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_integration_account_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UpdateIntegrationAccountRequest {
  /// Returns a new [UpdateIntegrationAccountRequest] instance.
  UpdateIntegrationAccountRequest({

     this.label,

     this.isDefault,
  });

  @JsonKey(
    
    name: r'label',
    required: false,
    includeIfNull: false,
  )


  final String? label;



  @JsonKey(
    
    name: r'is_default',
    required: false,
    includeIfNull: false,
  )


  final bool? isDefault;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UpdateIntegrationAccountRequest &&
      other.label == label &&
      other.isDefault == isDefault;

    @override
    int get hashCode =>
        (label == null ? 0 : label.hashCode) +
        isDefault.hashCode;

  factory UpdateIntegrationAccountRequest.fromJson(Map<String, dynamic> json) => _$UpdateIntegrationAccountRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateIntegrationAccountRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

