//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pin_bot_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PinBotResponse {
  /// Returns a new [PinBotResponse] instance.
  PinBotResponse({

    required  this.botId,

    required  this.pinned,

    required  this.pinnedAt,
  });

  @JsonKey(
    
    name: r'bot_id',
    required: true,
    includeIfNull: false,
  )


  final String botId;



  @JsonKey(
    
    name: r'pinned',
    required: true,
    includeIfNull: false,
  )


  final bool pinned;



  @JsonKey(
    
    name: r'pinned_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? pinnedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PinBotResponse &&
      other.botId == botId &&
      other.pinned == pinned &&
      other.pinnedAt == pinnedAt;

    @override
    int get hashCode =>
        botId.hashCode +
        pinned.hashCode +
        (pinnedAt == null ? 0 : pinnedAt.hashCode);

  factory PinBotResponse.fromJson(Map<String, dynamic> json) => _$PinBotResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PinBotResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

