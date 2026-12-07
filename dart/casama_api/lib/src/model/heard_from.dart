//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum HeardFrom {
      @JsonValue(r'instagram')
      instagram(r'instagram'),
      @JsonValue(r'facebook')
      facebook(r'facebook'),
      @JsonValue(r'tiktok')
      tiktok(r'tiktok'),
      @JsonValue(r'youtube')
      youtube(r'youtube'),
      @JsonValue(r'app_store')
      appStore(r'app_store'),
      @JsonValue(r'reddit')
      reddit(r'reddit'),
      @JsonValue(r'x')
      x(r'x'),
      @JsonValue(r'github')
      github(r'github'),
      @JsonValue(r'friend')
      friend(r'friend'),
      @JsonValue(r'search')
      search(r'search'),
      @JsonValue(r'ai_assistant')
      aiAssistant(r'ai_assistant'),
      @JsonValue(r'other')
      other(r'other');

  const HeardFrom(this.value);

  final String value;

  @override
  String toString() => value;
}
