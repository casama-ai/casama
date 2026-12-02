//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_capacity_refusals24h_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderCapacityRefusals24hInner {
  /// Returns a new [ProviderCapacityRefusals24hInner] instance.
  ProviderCapacityRefusals24hInner({

    required  this.reason,

    required  this.result,

    required  this.count,
  });

  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;



  @JsonKey(
    
    name: r'result',
    required: true,
    includeIfNull: false,
  )


  final String result;



  @JsonKey(
    
    name: r'count',
    required: true,
    includeIfNull: false,
  )


  final int count;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderCapacityRefusals24hInner &&
      other.reason == reason &&
      other.result == result &&
      other.count == count;

    @override
    int get hashCode =>
        reason.hashCode +
        result.hashCode +
        count.hashCode;

  factory ProviderCapacityRefusals24hInner.fromJson(Map<String, dynamic> json) => _$ProviderCapacityRefusals24hInnerFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderCapacityRefusals24hInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

