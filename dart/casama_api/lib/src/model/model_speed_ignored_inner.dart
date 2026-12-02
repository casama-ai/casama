//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'model_speed_ignored_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ModelSpeedIgnoredInner {
  /// Returns a new [ModelSpeedIgnoredInner] instance.
  ModelSpeedIgnoredInner({

    required  this.provider,

    required  this.since,

    required  this.until,

    required  this.p50TtftMs,

    required  this.windowCalls,

    required  this.strikes,
  });

      /// OpenRouter slug
  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final String provider;



  @JsonKey(
    
    name: r'since',
    required: true,
    includeIfNull: false,
  )


  final String since;



  @JsonKey(
    
    name: r'until',
    required: true,
    includeIfNull: false,
  )


  final String until;



  @JsonKey(
    
    name: r'p50_ttft_ms',
    required: true,
    includeIfNull: false,
  )


  final int p50TtftMs;



  @JsonKey(
    
    name: r'window_calls',
    required: true,
    includeIfNull: false,
  )


  final int windowCalls;



      /// Times skipped today (UTC)
  @JsonKey(
    
    name: r'strikes',
    required: true,
    includeIfNull: false,
  )


  final int strikes;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ModelSpeedIgnoredInner &&
      other.provider == provider &&
      other.since == since &&
      other.until == until &&
      other.p50TtftMs == p50TtftMs &&
      other.windowCalls == windowCalls &&
      other.strikes == strikes;

    @override
    int get hashCode =>
        provider.hashCode +
        since.hashCode +
        until.hashCode +
        p50TtftMs.hashCode +
        windowCalls.hashCode +
        strikes.hashCode;

  factory ModelSpeedIgnoredInner.fromJson(Map<String, dynamic> json) => _$ModelSpeedIgnoredInnerFromJson(json);

  Map<String, dynamic> toJson() => _$ModelSpeedIgnoredInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

