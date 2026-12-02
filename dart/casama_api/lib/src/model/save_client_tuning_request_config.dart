//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/save_client_tuning_request_config_all_of_overrides_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'save_client_tuning_request_config.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SaveClientTuningRequestConfig {
  /// Returns a new [SaveClientTuningRequestConfig] instance.
  SaveClientTuningRequestConfig({

     this.overrides,
  });

  @JsonKey(
    
    name: r'overrides',
    required: false,
    includeIfNull: false,
  )


  final List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SaveClientTuningRequestConfig &&
      other.overrides == overrides;

    @override
    int get hashCode =>
        overrides.hashCode;

  factory SaveClientTuningRequestConfig.fromJson(Map<String, dynamic> json) => _$SaveClientTuningRequestConfigFromJson(json);

  Map<String, dynamic> toJson() => _$SaveClientTuningRequestConfigToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

