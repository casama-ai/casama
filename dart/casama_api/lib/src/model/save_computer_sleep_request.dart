//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/save_computer_sleep_request_config.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'save_computer_sleep_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SaveComputerSleepRequest {
  /// Returns a new [SaveComputerSleepRequest] instance.
  SaveComputerSleepRequest({

    required  this.config,
  });

  @JsonKey(
    
    name: r'config',
    required: true,
    includeIfNull: false,
  )


  final SaveComputerSleepRequestConfig config;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SaveComputerSleepRequest &&
      other.config == config;

    @override
    int get hashCode =>
        config.hashCode;

  factory SaveComputerSleepRequest.fromJson(Map<String, dynamic> json) => _$SaveComputerSleepRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SaveComputerSleepRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

