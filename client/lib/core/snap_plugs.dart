import 'analytics.dart';
import 'distribution.dart';
import 'snap_env_stub.dart' if (dart.library.io) 'snap_env_io.dart';

final _reported = <String>{};

/// The strict snap (D-643): whether the microphone plug (`audio-record`) is disconnected, which
/// the store doesn't connect on its own. Reports `snap_plug_missing` once per session. Always
/// false outside the snap.
Future<bool> snapMicMissing(String source) async {
  if (!isSnapBuild) return false;
  if (await snapPlugConnected('audio-record')) return false;
  if (_reported.add('audio-record')) {
    Analytics.log('snap_plug_missing', {
      'plug': 'audio_record',
      'source': source,
    });
  }
  return true;
}
