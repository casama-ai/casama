//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/save_client_tuning_request_config.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'save_client_tuning_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SaveClientTuningRequest {
  /// Returns a new [SaveClientTuningRequest] instance.
  SaveClientTuningRequest({

    required  this.config,
  });

  @JsonKey(
    
    name: r'config',
    required: true,
    includeIfNull: false,
  )


  final SaveClientTuningRequestConfig config;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SaveClientTuningRequest &&
      other.config == config;

    @override
    int get hashCode =>
        config.hashCode;

  factory SaveClientTuningRequest.fromJson(Map<String, dynamic> json) => _$SaveClientTuningRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SaveClientTuningRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

