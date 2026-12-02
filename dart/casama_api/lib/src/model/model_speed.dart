//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/model_speed_window.dart';
import 'package:casama_api/src/model/model_speed_ignored_inner.dart';
import 'package:casama_api/src/model/model_speed_providers_inner.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'model_speed.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ModelSpeed {
  /// Returns a new [ModelSpeed] instance.
  ModelSpeed({

    required  this.slowMs,

    required  this.hour,

    required  this.day,

    required  this.providers,

    required  this.ignored,
  });

      /// The alarm line for the median first token
  @JsonKey(
    
    name: r'slow_ms',
    required: true,
    includeIfNull: false,
  )


  final int slowMs;



  @JsonKey(
    
    name: r'hour',
    required: true,
    includeIfNull: false,
  )


  final ModelSpeedWindow hour;



  @JsonKey(
    
    name: r'day',
    required: true,
    includeIfNull: false,
  )


  final ModelSpeedWindow day;



  @JsonKey(
    
    name: r'providers',
    required: true,
    includeIfNull: false,
  )


  final List<ModelSpeedProvidersInner> providers;



  @JsonKey(
    
    name: r'ignored',
    required: true,
    includeIfNull: false,
  )


  final List<ModelSpeedIgnoredInner> ignored;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ModelSpeed &&
      other.slowMs == slowMs &&
      other.hour == hour &&
      other.day == day &&
      other.providers == providers &&
      other.ignored == ignored;

    @override
    int get hashCode =>
        slowMs.hashCode +
        hour.hashCode +
        day.hashCode +
        providers.hashCode +
        ignored.hashCode;

  factory ModelSpeed.fromJson(Map<String, dynamic> json) => _$ModelSpeedFromJson(json);

  Map<String, dynamic> toJson() => _$ModelSpeedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

