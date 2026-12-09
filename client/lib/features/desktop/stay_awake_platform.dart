import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'stay_awake.dart';

/// Why a hold didn't (fully) work. The values are the `reason` of `keep_awake_hold_failed`.
abstract final class StayAwakeFailure {
  /// Mac: the lid helper waits for the person's yes in System Settings → Login Items.
  static const needsApproval = 'needs_approval';

  /// Mac: this build has no lid helper (a debug run; release builds carry it).
  static const helperMissing = 'helper_missing';
  static const helperFailed = 'helper_failed';
  static const noCaffeinate = 'no_caffeinate';
  static const powercfgFailed = 'powercfg_failed';
  static const inhibitMissing = 'inhibit_missing';
  static const inhibitDenied = 'inhibit_denied';
}

/// What one operating system does to keep this computer awake (KEEP-AWAKE-PLAN §4).
abstract class StayAwakePlatform {
  /// Whether this computer has a built-in battery (a laptop). Desktops get no lid choice.
  Future<bool> hasBattery();

  /// True on mains power, false on battery, null when it can't be told. Null holds: where we
  /// can't tell, the change itself only applies on mains (macOS `caffeinate -s`, Windows AC values).
  Future<bool?> onMains();

  /// Holds for [mode] (never [StayAwakeMode.off]); called again every poll, so it must be cheap
  /// when nothing changed. Returns null, or a [StayAwakeFailure] (the idle hold may still be on).
  Future<String?> hold(StayAwakeMode mode);

  /// Lets go of everything [hold] did.
  Future<void> release();

  /// At app start: undo what an app that crashed left behind.
  Future<void> recover() async {}

  /// The person left lid-closed mode: remove what it needed (the Mac helper).
  Future<void> forgetLid() async {}

  /// Opens where the person approves the lid helper (Mac).
  Future<void> openApproval() async {}

  static StayAwakePlatform? forThisComputer() {
    if (kIsWeb) return null;
    if (Platform.isMacOS) return MacStayAwake();
    if (Platform.isWindows) return WindowsStayAwake();
    if (Platform.isLinux) return LinuxStayAwake();
    return null;
  }
}

Future<ProcessResult?> _run(String exe, List<String> args) async {
  try {
    return await Process.run(exe, args).timeout(const Duration(seconds: 15));
  } catch (_) {
    return null;
  }
}

/// macOS: `caffeinate -s` while plugged in (it holds only on mains power and dies with the app),
/// and for the lid a launchd helper (`client/macos/AwakeHelper`) that sets `pmset disablesleep`
/// while this app's heartbeat file is fresh, the Mac is on mains and isn't hot.
class MacStayAwake extends StayAwakePlatform {
  static const _channel = MethodChannel('casama/mac');
  Process? _caffeinate;
  Timer? _beat;
  bool _lidOn = false;

  @override
  Future<bool> hasBattery() async {
    final r = await _run('/usr/bin/pmset', ['-g', 'batt']);
    // Can't tell: offer the lid choice rather than hide it from a laptop.
    if (r == null || r.exitCode != 0) return true;
    return r.stdout.toString().contains('InternalBattery');
  }

  @override
  Future<bool?> onMains() async {
    final out =
        (await _run('/usr/bin/pmset', ['-g', 'batt']))?.stdout.toString() ?? '';
    if (out.contains("'AC Power'")) return true;
    if (out.contains("'Battery Power'")) return false;
    return null;
  }

  @override
  Future<String?> hold(StayAwakeMode mode) async {
    if (_caffeinate == null) {
      try {
        final p = await Process.start('/usr/bin/caffeinate', [
          '-s',
          '-w',
          '$pid',
        ]);
        _caffeinate = p;
        unawaited(
          p.exitCode.then((_) {
            if (identical(_caffeinate, p)) _caffeinate = null;
          }),
        );
      } catch (_) {
        return StayAwakeFailure.noCaffeinate;
      }
    }
    if (mode != StayAwakeMode.lidClosed) {
      await _stopLid();
      return null;
    }
    // Each poll checks the helper is still allowed: the person can switch it off in Login
    // Items at any time, and the heartbeat alone wouldn't show that.
    final status = await _helper(_lidOn ? 'status' : 'register');
    if (status != 'enabled') {
      await _stopLid();
      return switch (status) {
        'requiresApproval' => StayAwakeFailure.needsApproval,
        'missing' => StayAwakeFailure.helperMissing,
        _ => StayAwakeFailure.helperFailed,
      };
    }
    if (!_lidOn) {
      _lidOn = true;
      await _noAppNap(true);
    }
    await _writeBeat();
    _beat ??= Timer.periodic(
      const Duration(seconds: 20),
      (_) => unawaited(_writeBeat()),
    );
    return null;
  }

  Future<String?> _helper(String action) async {
    try {
      return await _channel.invokeMethod<String>('awakeHelper', action);
    } catch (_) {
      return null;
    }
  }

  /// The helper reads this file's age: older than 90 seconds and it lets the Mac sleep again.
  static Future<File> _beatFile() async =>
      File('${(await getApplicationSupportDirectory()).path}/stay-awake-lid');

  Future<void> _writeBeat() async {
    try {
      final f = await _beatFile();
      await f.parent.create(recursive: true);
      await f.writeAsString(
        '${DateTime.now().toUtc().toIso8601String()}\n',
        flush: true,
      );
    } catch (_) {}
  }

  /// A napping app's timers stretch past the helper's 90-second limit.
  Future<void> _noAppNap(bool on) async {
    try {
      await _channel.invokeMethod<void>('noAppNap', on);
    } catch (_) {}
  }

  Future<void> _stopLid() async {
    _beat?.cancel();
    _beat = null;
    if (_lidOn) await _noAppNap(false);
    _lidOn = false;
    try {
      final f = await _beatFile();
      if (f.existsSync()) await f.delete();
    } catch (_) {}
  }

  @override
  Future<void> release() async {
    _caffeinate?.kill();
    _caffeinate = null;
    await _stopLid();
  }

  @override
  Future<void> recover() => _stopLid();

  @override
  Future<void> forgetLid() async {
    await _stopLid();
    await _helper('unregister');
  }

  @override
  Future<void> openApproval() async {
    try {
      await _channel.invokeMethod<void>('openLoginItems');
    } catch (_) {}
  }
}

/// Windows: the active power plan's plugged-in values only (sleep and hibernate after: never; lid:
/// do nothing), so battery behaviour never changes. The old values are kept and put back on
/// release, and at the next start if the app died holding them.
class WindowsStayAwake extends StayAwakePlatform {
  static const _savedKey = 'casama.stay_awake.windows_saved';
  static const _idle = [
    ('SUB_SLEEP', 'STANDBYIDLE'),
    ('SUB_SLEEP', 'HIBERNATEIDLE'),
  ];
  static const _lid = ('SUB_BUTTONS', 'LIDACTION');
  StayAwakeMode? _held;
  bool? _battery;

  /// The AC value from `powercfg /q`: the labels are in the system's language, but the last two
  /// hex numbers are always the AC value, then the DC one.
  @visibleForTesting
  static int? acValueFrom(String out) {
    final hex = RegExp(r'0x([0-9a-fA-F]+)').allMatches(out).toList();
    if (hex.length < 2) return null;
    return int.tryParse(hex[hex.length - 2].group(1)!, radix: 16);
  }

  Future<int?> _query((String, String) s) async {
    final r = await _run('powercfg', ['/q', 'SCHEME_CURRENT', s.$1, s.$2]);
    if (r == null || r.exitCode != 0) return null;
    return acValueFrom(r.stdout.toString());
  }

  Future<bool> _set((String, String) s, int v) async {
    final r = await _run('powercfg', [
      '/setacvalueindex',
      'SCHEME_CURRENT',
      s.$1,
      s.$2,
      '$v',
    ]);
    return r != null && r.exitCode == 0;
  }

  Future<Map<String, int>> _loadSaved() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_savedKey);
      if (raw == null) return {};
      return (jsonDecode(raw) as Map<String, dynamic>).map(
        (k, v) => MapEntry(k, v as int),
      );
    } catch (_) {
      return {};
    }
  }

  Future<void> _store(Map<String, int> saved) async {
    final prefs = await SharedPreferences.getInstance();
    if (saved.isEmpty) {
      await prefs.remove(_savedKey);
    } else {
      await prefs.setString(_savedKey, jsonEncode(saved));
    }
  }

  @override
  Future<bool> hasBattery() async {
    if (_battery != null) return _battery!;
    final r = await _run('powershell', [
      '-NoProfile',
      '-NonInteractive',
      '-Command',
      '(Get-CimInstance Win32_Battery | Measure-Object).Count',
    ]);
    return _battery =
        (int.tryParse(r?.stdout.toString().trim() ?? '') ?? 0) > 0;
  }

  @override
  Future<bool?> onMains() async => null;

  @override
  Future<String?> hold(StayAwakeMode mode) async {
    if (_held == mode) return null;
    final saved = await _loadSaved();
    final want = [..._idle, if (mode == StayAwakeMode.lidClosed) _lid];
    var ok = true;
    for (final s in want) {
      if (!saved.containsKey(s.$2)) {
        final v = await _query(s);
        if (v == null) {
          // Hibernate is often switched off altogether; only sleep and the lid must work.
          if (s.$2 != 'HIBERNATEIDLE') ok = false;
          continue;
        }
        saved[s.$2] = v;
        await _store(saved);
      }
      if (!await _set(s, 0) && s.$2 != 'HIBERNATEIDLE') ok = false;
    }
    // Back from lid-closed to plugged in: the lid acts as it did before.
    if (mode != StayAwakeMode.lidClosed && saved.containsKey(_lid.$2)) {
      ok = await _set(_lid, saved.remove(_lid.$2)!) && ok;
      await _store(saved);
    }
    ok =
        ((await _run('powercfg', ['/setactive', 'SCHEME_CURRENT']))?.exitCode ==
            0) &&
        ok;
    if (!ok) return StayAwakeFailure.powercfgFailed;
    _held = mode;
    return null;
  }

  @override
  Future<void> release() async {
    _held = null;
    final saved = await _loadSaved();
    if (saved.isEmpty) return;
    for (final s in [..._idle, _lid]) {
      final v = saved[s.$2];
      if (v != null) await _set(s, v);
    }
    await _run('powercfg', ['/setactive', 'SCHEME_CURRENT']);
    await _store({});
  }

  @override
  Future<void> recover() => release();
}

/// Linux: a `systemd-inhibit` lock held by a child that ends with the app (`tail --pid`). The lid
/// is one more thing it inhibits. Battery is read from /sys and the lock let go on battery.
class LinuxStayAwake extends StayAwakePlatform {
  Process? _inhibit;
  StayAwakeMode? _held;

  static List<Directory> _supplies() {
    try {
      return [
        for (final e in Directory('/sys/class/power_supply').listSync())
          Directory(e.path),
      ];
    } catch (_) {
      return const [];
    }
  }

  static String? _read(Directory d, String name) {
    try {
      return File('${d.path}/$name').readAsStringSync().trim();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<bool> hasBattery() async => _supplies().any(
    (d) => _read(d, 'type') == 'Battery' && _read(d, 'scope') != 'Device',
  );

  @override
  Future<bool?> onMains() async {
    final supplies = _supplies();
    final mains = supplies.where((d) => _read(d, 'type') == 'Mains').toList();
    if (mains.isNotEmpty) return mains.any((d) => _read(d, 'online') == '1');
    final batteries = supplies.where(
      (d) => _read(d, 'type') == 'Battery' && _read(d, 'scope') != 'Device',
    );
    if (batteries.any((d) => _read(d, 'status') == 'Discharging')) return false;
    return null;
  }

  @override
  Future<String?> hold(StayAwakeMode mode) async {
    if (_held == mode && _inhibit != null) return null;
    await release();
    final what = mode == StayAwakeMode.lidClosed
        ? 'sleep:idle:handle-lid-switch'
        : 'sleep:idle';
    try {
      final p = await Process.start('systemd-inhibit', [
        '--what=$what',
        '--who=Casama',
        '--why=Bots are using this computer',
        '--mode=block',
        'tail',
        '--pid=$pid',
        '-f',
        '/dev/null',
      ]);
      _inhibit = p;
      unawaited(
        p.exitCode.then((_) {
          if (identical(_inhibit, p)) {
            _inhibit = null;
            _held = null;
          }
        }),
      );
      // A refused lock (no polkit permission) exits at once.
      final early = await p.exitCode.timeout(
        const Duration(milliseconds: 700),
        onTimeout: () => -1,
      );
      if (early != -1) return StayAwakeFailure.inhibitDenied;
      _held = mode;
      return null;
    } on ProcessException {
      return StayAwakeFailure.inhibitMissing;
    }
  }

  @override
  Future<void> release() async {
    _inhibit?.kill();
    _inhibit = null;
    _held = null;
  }
}
