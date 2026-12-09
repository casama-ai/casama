import 'dart:io';

import 'package:flutter/foundation.dart';

import 'local_server.dart';
import '../../core/remote_content.dart';

/// Where Docker stands on this computer, as the guided setup shows it (D-309).
enum DockerState {
  /// `docker info` answers and Compose v2 is there.
  ready,

  /// No `docker` command and no Docker Desktop app.
  notInstalled,

  /// Installed, but the engine isn't running (Docker Desktop closed, or the service stopped).
  notRunning,

  /// Linux: the engine runs, but this user may not use it (not in the `docker` group).
  noPermission,

  /// An engine without Compose v2 (an old or stripped-down install).
  noCompose,
}

/// Looks at Docker without changing anything, and opens it or its download when asked.
class DockerCheck {
  DockerCheck({
    ProcessRunner? runner,
    TargetPlatform? platform,
    bool Function(String path)? exists,
  }) : runner = runner ?? SystemProcessRunner(),
       platform = platform ?? defaultTargetPlatform,
       exists = exists ?? ((p) => Directory(p).existsSync());

  final ProcessRunner runner;
  final TargetPlatform platform;
  final bool Function(String path) exists;

  bool get isMac => platform == TargetPlatform.macOS;
  bool get isWindows => platform == TargetPlatform.windows;

  /// Docker comes as the Docker Desktop app here (Mac and Windows), which the app can open.
  bool get desktopApp => isMac || isWindows;

  /// Docker Desktop's usual place on Windows.
  static String get windowsApp => '${Platform.environment['ProgramFiles'] ?? r'C:\Program Files'}\\Docker\\Docker\\Docker Desktop.exe';

  /// Docker Desktop's usual places on a Mac.
  static List<String> get macDockerApps => [
    '/Applications/Docker.app',
    if ((Platform.environment['HOME'] ?? '').isNotEmpty)
      '${Platform.environment['HOME']}/Applications/Docker.app',
  ];

  /// OrbStack's usual places on a Mac.
  static List<String> get macOrbStackApps => [
    '/Applications/OrbStack.app',
    if ((Platform.environment['HOME'] ?? '').isNotEmpty)
      '${Platform.environment['HOME']}/Applications/OrbStack.app',
  ];

  /// Docker Desktop and OrbStack app bundles on a Mac.
  static List<String> get macApps => [...macDockerApps, ...macOrbStackApps];

  /// What the last [state] check saw, in Docker's own words, for the "taking a while" help.
  String? lastDetail;

  Future<DockerState> state() async {
    lastDetail = null;
    final ProcessResult info;
    try {
      info = await runner.run('docker', ['info', '--format', '{{.ServerVersion}}']);
    } on ProcessException {
      // No command line yet: Docker Desktop puts it on the PATH the first time it is opened.
      lastDetail = 'docker: command not found';
      if (isWindows) return File(windowsApp).existsSync() ? DockerState.notRunning : DockerState.notInstalled;
      return isMac && macApps.any(exists) ? DockerState.notRunning : DockerState.notInstalled;
    }
    if (info.exitCode != 0) {
      final said = '${info.stderr}'.trim();
      lastDetail = said.isEmpty ? 'docker info: exit ${info.exitCode}' : _lastLines(said);
      if (!desktopApp && said.toLowerCase().contains('permission denied')) return DockerState.noPermission;
      return DockerState.notRunning;
    }
    try {
      final compose = await runner.run('docker', ['compose', 'version']);
      if (compose.exitCode != 0) {
        lastDetail = _lastLines('${compose.stderr}'.trim());
        return DockerState.noCompose;
      }
    } on ProcessException {
      return DockerState.noCompose;
    }
    return DockerState.ready;
  }

  static String _lastLines(String s) {
    final lines = s.split('\n').where((l) => l.trim().isNotEmpty).toList();
    return lines.skip(lines.length > 3 ? lines.length - 3 : 0).join('\n');
  }

  /// Whether this Mac has an Apple chip (true also when the app itself runs translated).
  Future<bool> appleChip() async {
    try {
      final r = await runner.run('sysctl', ['-n', 'hw.optional.arm64']);
      return r.exitCode == 0 && '${r.stdout}'.trim() == '1';
    } catch (_) {
      return false;
    }
  }

  /// The download for this computer: Docker Desktop's installer on a Mac (the right one for its
  /// chip) or Windows (it sets up WSL 2 itself), Docker's install guide on Linux.
  Future<Uri> downloadUrl() async {
    if (isWindows) return remoteUri('docker_windows', 'https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe');
    if (!isMac) return remoteUri('docker_linux', 'https://docs.docker.com/engine/install/');
    final arch = await appleChip() ? 'arm64' : 'amd64';
    return remoteUri('docker_mac_$arch', 'https://desktop.docker.com/mac/main/$arch/Docker.dmg');
  }

  /// Opens Docker Desktop (or OrbStack if installed without Docker Desktop) on a Mac, or Docker
  /// Desktop on Windows. Returns false when it couldn't be opened.
  Future<bool> open() async {
    if (isWindows) {
      try {
        return (await runner.run('cmd', ['/c', 'start', '', windowsApp])).exitCode == 0;
      } catch (_) {
        return false;
      }
    }
    if (!isMac) return false;
    final hasDocker = macDockerApps.any(exists);
    final hasOrb = macOrbStackApps.any(exists);
    final apps = !hasDocker && hasOrb ? const ['OrbStack', 'Docker'] : const ['Docker', 'OrbStack'];
    for (final app in apps) {
      try {
        if ((await runner.run('open', ['-a', app])).exitCode == 0) return true;
      } catch (_) {}
      if (!hasOrb) break;
    }
    return false;
  }

  /// Free disk space in GB where the server's data goes, or null when it can't be read.
  Future<double?> freeDiskGb() async {
    if (isWindows) return null;
    try {
      final r = await runner.run('df', ['-Pk', Platform.environment['HOME'] ?? '/']);
      if (r.exitCode != 0) return null;
      final lines = '${r.stdout}'.trim().split('\n');
      if (lines.length < 2) return null;
      final cols = lines.last.trim().split(RegExp(r'\s+'));
      final kb = cols.length > 3 ? int.tryParse(cols[3]) : null;
      return kb == null ? null : kb / (1024 * 1024);
    } catch (_) {
      return null;
    }
  }
}

/// What the Linux fixes are, as commands the page shows to copy.
abstract final class DockerCommands {
  static const start = 'sudo systemctl start docker';
  static const allowUser = r'sudo usermod -aG docker $USER';
}
