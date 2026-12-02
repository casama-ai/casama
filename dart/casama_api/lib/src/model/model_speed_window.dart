//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'model_speed_window.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ModelSpeedWindow {
  /// Returns a new [ModelSpeedWindow] instance.
  ModelSpeedWindow({

    required  this.calls,

    required  this.ttftP50Ms,

    required  this.ttftP90Ms,

    required  this.modelP50Ms,

    required  this.modelP90Ms,

    required  this.cacheHitRate,
  });

  @JsonKey(
    
    name: r'calls',
    required: true,
    includeIfNull: false,
  )


  final int calls;



      /// Median time to first token
  @JsonKey(
    
    name: r'ttft_p50_ms',
    required: true,
    includeIfNull: true,
  )


  final int? ttftP50Ms;



  @JsonKey(
    
    name: r'ttft_p90_ms',
    required: true,
    includeIfNull: true,
  )


  final int? ttftP90Ms;



      /// Median whole model call, request to finish
  @JsonKey(
    
    name: r'model_p50_ms',
    required: true,
    includeIfNull: true,
  )


  final int? modelP50Ms;



  @JsonKey(
    
    name: r'model_p90_ms',
    required: true,
    includeIfNull: true,
  )


  final int? modelP90Ms;



      /// Cached share of the prompt tokens, 0-1; null without calls
  @JsonKey(
    
    name: r'cache_hit_rate',
    required: true,
    includeIfNull: true,
  )


  final num? cacheHitRate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ModelSpeedWindow &&
      other.calls == calls &&
      other.ttftP50Ms == ttftP50Ms &&
      other.ttftP90Ms == ttftP90Ms &&
      other.modelP50Ms == modelP50Ms &&
      other.modelP90Ms == modelP90Ms &&
      other.cacheHitRate == cacheHitRate;

    @override
    int get hashCode =>
        calls.hashCode +
        (ttftP50Ms == null ? 0 : ttftP50Ms.hashCode) +
        (ttftP90Ms == null ? 0 : ttftP90Ms.hashCode) +
        (modelP50Ms == null ? 0 : modelP50Ms.hashCode) +
        (modelP90Ms == null ? 0 : modelP90Ms.hashCode) +
        (cacheHitRate == null ? 0 : cacheHitRate.hashCode);

  factory ModelSpeedWindow.fromJson(Map<String, dynamic> json) => _$ModelSpeedWindowFromJson(json);

  Map<String, dynamic> toJson() => _$ModelSpeedWindowToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

