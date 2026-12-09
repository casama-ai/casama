//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/bot_mascot.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'draft_bot_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DraftBotResponse {
  /// Returns a new [DraftBotResponse] instance.
  DraftBotResponse({

    required  this.name,

    required  this.personaMd,

    required  this.summary,

    required  this.mascot,

    required  this.starters,

    required  this.source_,
  });

      /// A short person's name for the bot; null when none was drafted
  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: true,
  )


  final String? name;



      /// The bot's instructions
  @JsonKey(
    
    name: r'persona_md',
    required: true,
    includeIfNull: false,
  )


  final String personaMd;



      /// One line saying what it does, for the preview
  @JsonKey(
    
    name: r'summary',
    required: true,
    includeIfNull: true,
  )


  final String? summary;



  @JsonKey(
    
    name: r'mascot',
    required: true,
    includeIfNull: true,
  )


  final BotMascot? mascot;



  @JsonKey(
    
    name: r'starters',
    required: true,
    includeIfNull: false,
  )


  final List<String> starters;



      /// `ai` when a model wrote it; `rules` when the description was used as written
  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: false,
  )


  final DraftBotResponseSource_Enum source_;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DraftBotResponse &&
      other.name == name &&
      other.personaMd == personaMd &&
      other.summary == summary &&
      other.mascot == mascot &&
      other.starters == starters &&
      other.source_ == source_;

    @override
    int get hashCode =>
        (name == null ? 0 : name.hashCode) +
        personaMd.hashCode +
        (summary == null ? 0 : summary.hashCode) +
        (mascot == null ? 0 : mascot.hashCode) +
        starters.hashCode +
        source_.hashCode;

  factory DraftBotResponse.fromJson(Map<String, dynamic> json) => _$DraftBotResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DraftBotResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

/// `ai` when a model wrote it; `rules` when the description was used as written
enum DraftBotResponseSource_Enum {
    /// `ai` when a model wrote it; `rules` when the description was used as written
@JsonValue(r'ai')
ai(r'ai'),
    /// `ai` when a model wrote it; `rules` when the description was used as written
@JsonValue(r'rules')
rules(r'rules');

const DraftBotResponseSource_Enum(this.value);

final String value;

@override
String toString() => value;
}


