//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/outcome_kind.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bot_outcome.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BotOutcome {
  /// Returns a new [BotOutcome] instance.
  BotOutcome({

    required  this.text,

    required  this.kind,

    required  this.at,
  });

      /// Short outcome line (60 chars at most)
  @JsonKey(
    
    name: r'text',
    required: true,
    includeIfNull: false,
  )


  final String text;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final OutcomeKind kind;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BotOutcome &&
      other.text == text &&
      other.kind == kind &&
      other.at == at;

    @override
    int get hashCode =>
        text.hashCode +
        kind.hashCode +
        at.hashCode;

  factory BotOutcome.fromJson(Map<String, dynamic> json) => _$BotOutcomeFromJson(json);

  Map<String, dynamic> toJson() => _$BotOutcomeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

