//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum ChannelPollStatus {
      @JsonValue(r'connected')
      connected(r'connected'),
      @JsonValue(r'waiting_first_message')
      waitingFirstMessage(r'waiting_first_message'),
      @JsonValue(r'invalid_token')
      invalidToken(r'invalid_token'),
      @JsonValue(r'conflict')
      conflict(r'conflict'),
      @JsonValue(r'paused')
      paused(r'paused');

  const ChannelPollStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
