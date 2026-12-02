//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'stream_meter.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class StreamMeter {
  /// Returns a new [StreamMeter] instance.
  StreamMeter({

    required  this.runningSince,

    required  this.usdPerHour,

    required  this.todayUsd,

    required  this.byo,

    required  this.provider,
  });

      /// When the current live compute interval started (UTC ISO).
  @JsonKey(
    
    name: r'running_since',
    required: true,
    includeIfNull: false,
  )


  final DateTime runningSince;



      /// Effective hourly rate in USD; 0 for BYO workspace credentials, local, or free providers.
          // minimum: 0
  @JsonKey(
    
    name: r'usd_per_hour',
    required: true,
    includeIfNull: false,
  )


  final num usdPerHour;



      /// Already-flushed computer_seconds cost for this computer today (UTC).
          // minimum: 0
  @JsonKey(
    
    name: r'today_usd',
    required: true,
    includeIfNull: false,
  )


  final num todayUsd;



      /// True when the workspace supplies its own provider credentials ($0 billed by Casama).
  @JsonKey(
    
    name: r'byo',
    required: true,
    includeIfNull: false,
  )


  final bool byo;



      /// Sandbox provider id (e.g. instabox, e2b, daytona, docker).
  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final String provider;





    @override
    bool operator ==(Object other) => identical(this, other) || other is StreamMeter &&
      other.runningSince == runningSince &&
      other.usdPerHour == usdPerHour &&
      other.todayUsd == todayUsd &&
      other.byo == byo &&
      other.provider == provider;

    @override
    int get hashCode =>
        runningSince.hashCode +
        usdPerHour.hashCode +
        todayUsd.hashCode +
        byo.hashCode +
        provider.hashCode;

  factory StreamMeter.fromJson(Map<String, dynamic> json) => _$StreamMeterFromJson(json);

  Map<String, dynamic> toJson() => _$StreamMeterToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

