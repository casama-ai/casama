import 'dart:io';

/// Whether this process is Casama's strict snap (STRICT-SNAP-PLAN §2): snapcraft.yaml sets
/// CASAMA_DISTRIBUTION=snap, and it counts only while the running executable sits inside the snap
/// ($SNAP), so a tarball or AppImage started with that variable stays a full build.
bool strictSnapEnvironment({
  Map<String, String>? environment,
  String? executable,
}) {
  final env = environment ?? Platform.environment;
  if (env['CASAMA_DISTRIBUTION'] != 'snap') return false;
  final snap = env['SNAP'] ?? '';
  if (snap.isEmpty) return false;
  return (executable ?? Platform.resolvedExecutable).startsWith('$snap/');
}

/// Whether the snap's [plug] is connected (`snapctl is-connected` exits 0). True when it can't
/// tell, so a missing snapctl never blocks a feature.
Future<bool> snapPlugConnected(String plug) async {
  try {
    final r = await Process.run('snapctl', ['is-connected', plug]);
    return r.exitCode == 0 || r.exitCode > 1;
  } catch (_) {
    return true;
  }
}
