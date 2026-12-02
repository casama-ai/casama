//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_usage_slice.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUsageSlice {
  /// Returns a new [AdminUsageSlice] instance.
  AdminUsageSlice({

    required  this.key,

    required  this.costUsd,

    required  this.calls,
  });

  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'cost_usd',
    required: true,
    includeIfNull: false,
  )


  final num costUsd;



  @JsonKey(
    
    name: r'calls',
    required: true,
    includeIfNull: false,
  )


  final int calls;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUsageSlice &&
      other.key == key &&
      other.costUsd == costUsd &&
      other.calls == calls;

    @override
    int get hashCode =>
        key.hashCode +
        costUsd.hashCode +
        calls.hashCode;

  factory AdminUsageSlice.fromJson(Map<String, dynamic> json) => _$AdminUsageSliceFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUsageSliceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

