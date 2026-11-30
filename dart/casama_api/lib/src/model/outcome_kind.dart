//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum OutcomeKind {
      @JsonValue(r'done')
      done(r'done'),
      @JsonValue(r'needs_you')
      needsYou(r'needs_you'),
      @JsonValue(r'working')
      working(r'working'),
      @JsonValue(r'failed')
      failed(r'failed');

  const OutcomeKind(this.value);

  final String value;

  @override
  String toString() => value;
}
