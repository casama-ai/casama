/// The web has no snaps (snap_env_io.dart).
bool strictSnapEnvironment({
  Map<String, String>? environment,
  String? executable,
}) => false;

Future<bool> snapPlugConnected(String plug) async => true;
