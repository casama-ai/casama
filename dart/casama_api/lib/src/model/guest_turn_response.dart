//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'guest_turn_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GuestTurnResponse {
  /// Returns a new [GuestTurnResponse] instance.
  GuestTurnResponse({

    required  this.reply,

    required  this.turnNumber,

    required  this.turnsRemaining,

    required  this.requiresSignIn,
  });

  @JsonKey(
    
    name: r'reply',
    required: true,
    includeIfNull: false,
  )


  final String reply;



          // minimum: 1
  @JsonKey(
    
    name: r'turn_number',
    required: true,
    includeIfNull: false,
  )


  final int turnNumber;



          // minimum: 0
  @JsonKey(
    
    name: r'turns_remaining',
    required: true,
    includeIfNull: false,
  )


  final int turnsRemaining;



  @JsonKey(
    
    name: r'requires_sign_in',
    required: true,
    includeIfNull: false,
  )


  final bool requiresSignIn;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GuestTurnResponse &&
      other.reply == reply &&
      other.turnNumber == turnNumber &&
      other.turnsRemaining == turnsRemaining &&
      other.requiresSignIn == requiresSignIn;

    @override
    int get hashCode =>
        reply.hashCode +
        turnNumber.hashCode +
        turnsRemaining.hashCode +
        requiresSignIn.hashCode;

  factory GuestTurnResponse.fromJson(Map<String, dynamic> json) => _$GuestTurnResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GuestTurnResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

