//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_failed_run_code.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminFailedRunCode {
  /// Returns a new [AdminFailedRunCode] instance.
  AdminFailedRunCode({

    required  this.code,

    required  this.runs,
  });

  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'runs',
    required: true,
    includeIfNull: false,
  )


  final int runs;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminFailedRunCode &&
      other.code == code &&
      other.runs == runs;

    @override
    int get hashCode =>
        code.hashCode +
        runs.hashCode;

  factory AdminFailedRunCode.fromJson(Map<String, dynamic> json) => _$AdminFailedRunCodeFromJson(json);

  Map<String, dynamic> toJson() => _$AdminFailedRunCodeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

