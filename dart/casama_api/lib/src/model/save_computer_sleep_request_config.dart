//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/save_client_tuning_request_config_all_of_overrides_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'save_computer_sleep_request_config.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SaveComputerSleepRequestConfig {
  /// Returns a new [SaveComputerSleepRequestConfig] instance.
  SaveComputerSleepRequestConfig({

     this.overrides,
  });

  @JsonKey(
    
    name: r'overrides',
    required: false,
    includeIfNull: false,
  )


  final List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SaveComputerSleepRequestConfig &&
      other.overrides == overrides;

    @override
    int get hashCode =>
        overrides.hashCode;

  factory SaveComputerSleepRequestConfig.fromJson(Map<String, dynamic> json) => _$SaveComputerSleepRequestConfigFromJson(json);

  Map<String, dynamic> toJson() => _$SaveComputerSleepRequestConfigToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

