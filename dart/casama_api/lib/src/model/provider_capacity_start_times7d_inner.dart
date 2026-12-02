//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_capacity_start_times7d_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderCapacityStartTimes7dInner {
  /// Returns a new [ProviderCapacityStartTimes7dInner] instance.
  ProviderCapacityStartTimes7dInner({

    required  this.provider,

    required  this.count,

    required  this.p50Ms,

    required  this.p90Ms,
  });

  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final String provider;



  @JsonKey(
    
    name: r'count',
    required: true,
    includeIfNull: false,
  )


  final int count;



  @JsonKey(
    
    name: r'p50_ms',
    required: true,
    includeIfNull: false,
  )


  final int p50Ms;



  @JsonKey(
    
    name: r'p90_ms',
    required: true,
    includeIfNull: false,
  )


  final int p90Ms;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderCapacityStartTimes7dInner &&
      other.provider == provider &&
      other.count == count &&
      other.p50Ms == p50Ms &&
      other.p90Ms == p90Ms;

    @override
    int get hashCode =>
        provider.hashCode +
        count.hashCode +
        p50Ms.hashCode +
        p90Ms.hashCode;

  factory ProviderCapacityStartTimes7dInner.fromJson(Map<String, dynamic> json) => _$ProviderCapacityStartTimes7dInnerFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderCapacityStartTimes7dInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

