//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum RoutineDeliveryStatus {
      @JsonValue(r'started')
      started(r'started'),
      @JsonValue(r'batched')
      batched(r'batched'),
      @JsonValue(r'filtered')
      filtered(r'filtered'),
      @JsonValue(r'gate_skipped')
      gateSkipped(r'gate_skipped'),
      @JsonValue(r'deduped')
      deduped(r'deduped'),
      @JsonValue(r'cooldown')
      cooldown(r'cooldown'),
      @JsonValue(r'rate_limited')
      rateLimited(r'rate_limited'),
      @JsonValue(r'loop_paused')
      loopPaused(r'loop_paused'),
      @JsonValue(r'daily_cap')
      dailyCap(r'daily_cap'),
      @JsonValue(r'bad_signature')
      badSignature(r'bad_signature'),
      @JsonValue(r'error')
      error(r'error'),
      @JsonValue(r'dry_run_match')
      dryRunMatch(r'dry_run_match'),
      @JsonValue(r'dry_run_skip')
      dryRunSkip(r'dry_run_skip');

  const RoutineDeliveryStatus(this.value);

  final String value;

  @override
  String toString() => value;
}
