//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'model_speed_providers_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ModelSpeedProvidersInner {
  /// Returns a new [ModelSpeedProvidersInner] instance.
  ModelSpeedProvidersInner({

    required  this.provider,

    required  this.slug,

    required  this.calls1h,

    required  this.ttftP501hMs,

    required  this.calls1d,

    required  this.ttftP501dMs,
  });

      /// The host's name as OpenRouter gives it
  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final String provider;



  @JsonKey(
    
    name: r'slug',
    required: true,
    includeIfNull: false,
  )


  final String slug;



  @JsonKey(
    
    name: r'calls_1h',
    required: true,
    includeIfNull: false,
  )


  final int calls1h;



  @JsonKey(
    
    name: r'ttft_p50_1h_ms',
    required: true,
    includeIfNull: true,
  )


  final int? ttftP501hMs;



  @JsonKey(
    
    name: r'calls_1d',
    required: true,
    includeIfNull: false,
  )


  final int calls1d;



  @JsonKey(
    
    name: r'ttft_p50_1d_ms',
    required: true,
    includeIfNull: true,
  )


  final int? ttftP501dMs;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ModelSpeedProvidersInner &&
      other.provider == provider &&
      other.slug == slug &&
      other.calls1h == calls1h &&
      other.ttftP501hMs == ttftP501hMs &&
      other.calls1d == calls1d &&
      other.ttftP501dMs == ttftP501dMs;

    @override
    int get hashCode =>
        provider.hashCode +
        slug.hashCode +
        calls1h.hashCode +
        (ttftP501hMs == null ? 0 : ttftP501hMs.hashCode) +
        calls1d.hashCode +
        (ttftP501dMs == null ? 0 : ttftP501dMs.hashCode);

  factory ModelSpeedProvidersInner.fromJson(Map<String, dynamic> json) => _$ModelSpeedProvidersInnerFromJson(json);

  Map<String, dynamic> toJson() => _$ModelSpeedProvidersInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

