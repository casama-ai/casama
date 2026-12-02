//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
enum RoutineTrigger {
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'schedule')
      schedule(r'schedule'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'once')
      once(r'once'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'app_event')
      appEvent(r'app_event'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'github')
      github(r'github'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'webhook')
      webhook(r'webhook'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'calendar_event')
      calendarEvent(r'calendar_event'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'message')
      message(r'message'),
          /// schedule repeats on a cron; once runs a single time at run_at; app_event, github, webhook, calendar_event, message and device run on events
      @JsonValue(r'device')
      device(r'device');

  const RoutineTrigger(this.value);

  final String value;

  @override
  String toString() => value;
}
