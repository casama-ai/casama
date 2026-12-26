/// Cleans an OS version string (no-op on web; see device_details_io.dart).
String? normalizeOsVersion(String? raw) => null;

/// The web has no OS version or core count to read (see device_details_io.dart).
String? deviceOsVersion() => null;

/// The web has no device OS version or model to read.
Future<({String? osVersion, String? deviceModel})> deviceDetails() async =>
    (osVersion: null, deviceModel: null);

/// The web has no core count to read.
int? deviceCpuCores() => null;
