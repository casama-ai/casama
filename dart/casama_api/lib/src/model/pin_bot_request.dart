//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pin_bot_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PinBotRequest {
  /// Returns a new [PinBotRequest] instance.
  PinBotRequest({

    required  this.pinned,
  });

  @JsonKey(
    
    name: r'pinned',
    required: true,
    includeIfNull: false,
  )


  final bool pinned;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PinBotRequest &&
      other.pinned == pinned;

    @override
    int get hashCode =>
        pinned.hashCode;

  factory PinBotRequest.fromJson(Map<String, dynamic> json) => _$PinBotRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PinBotRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

