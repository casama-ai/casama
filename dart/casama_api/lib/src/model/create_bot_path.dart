//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// How the person started this bot in the New bot sheet (analytics only)
enum CreateBotPath {
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'persona_quick')
      personaQuick(r'persona_quick'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'persona_gallery')
      personaGallery(r'persona_gallery'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'describe')
      describe(r'describe'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'blank')
      blank(r'blank'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'import_file')
      importFile(r'import_file'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'import_agent')
      importAgent(r'import_agent'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'import_paste')
      importPaste(r'import_paste'),
          /// How the person started this bot in the New bot sheet (analytics only)
      @JsonValue(r'onboarding')
      onboarding(r'onboarding');

  const CreateBotPath(this.value);

  final String value;

  @override
  String toString() => value;
}
