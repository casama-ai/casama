import 'package:casama/features/desktop/stay_awake.dart';
import 'package:casama/features/desktop/stay_awake_platform.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Records what the controller asks of the operating system.
class FakeStayAwakePlatform extends StayAwakePlatform {
  bool battery = true;
  bool? mains = true;
  String? failure;
  final holds = <StayAwakeMode>[];
  int releases = 0;
  int recovers = 0;
  int forgets = 0;
  int approvals = 0;

  @override
  Future<bool> hasBattery() async => battery;
  @override
  Future<bool?> onMains() async => mains;
  @override
  Future<String?> hold(StayAwakeMode mode) async {
    holds.add(mode);
    return failure;
  }

  @override
  Future<void> release() async => releases++;
  @override
  Future<void> recover() async => recovers++;
  @override
  Future<void> forgetLid() async => forgets++;
  @override
  Future<void> openApproval() async => approvals++;
}

/// Keep this computer awake (D-675): held only while chosen and needed, on mains, and let go
/// otherwise.
void main() {
  late FakeStayAwakePlatform os;
  final awake = StayAwake.instance;

  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    os = FakeStayAwakePlatform();
    StayAwake.debugPlatform = os;
    StayAwake.debugSupported = true;
    await awake.debugReset();
  });

  tearDown(() async {
    await awake.debugReset();
    StayAwake.debugPlatform = null;
    StayAwake.debugSupported = null;
  });

  test(
    'off by default: nothing is held, even when bots need the computer',
    () async {
      awake.setNeed('companion', true);
      await awake.restore();
      await settle();
      expect(awake.mode, StayAwakeMode.off);
      expect(awake.state, StayAwakeState.off);
      expect(os.holds, isEmpty);
      expect(os.recovers, 1, reason: 'a crashed run is cleaned up at start');
    },
  );

  test(
    'a choice waits for a need, holds while needed and lets go after',
    () async {
      await awake.restore();
      await awake.setMode(StayAwakeMode.pluggedIn, source: 'companion');
      await settle();
      expect(awake.state, StayAwakeState.notNeeded);
      expect(os.holds, isEmpty);

      awake.setNeed('companion', true);
      await settle();
      expect(awake.state, StayAwakeState.holding);
      expect(os.holds, [StayAwakeMode.pluggedIn]);

      awake.setNeed('companion', false);
      await settle();
      expect(awake.state, StayAwakeState.notNeeded);
      expect(os.releases, 1);
    },
  );

  test(
    'the choice is remembered, and the old Link switch counts as plugged in',
    () async {
      SharedPreferences.setMockInitialValues({'casama.link.keep_awake': true});
      awake.setNeed('server', true);
      await awake.restore();
      await settle();
      expect(awake.mode, StayAwakeMode.pluggedIn);
      expect(os.holds, [StayAwakeMode.pluggedIn]);
      expect(
        (await SharedPreferences.getInstance()).getString(
          'casama.stay_awake.mode',
        ),
        'plugged_in',
      );
    },
  );

  test('on battery it pauses, and holds again once plugged in', () async {
    awake.setNeed('companion', true);
    await awake.restore();
    await awake.setMode(StayAwakeMode.lidClosed, source: 'companion');
    await settle();
    expect(os.holds, [StayAwakeMode.lidClosed]);

    os.mains = false;
    awake.refresh();
    await settle();
    expect(awake.state, StayAwakeState.pausedOnBattery);
    expect(os.releases, 1);

    os.mains = true;
    awake.refresh();
    await settle();
    expect(awake.state, StayAwakeState.holding);
    expect(os.holds.last, StayAwakeMode.lidClosed);
  });

  test(
    'leaving lid-closed mode removes what it needed; turning off lets go',
    () async {
      awake.setNeed('companion', true);
      await awake.restore();
      await awake.setMode(StayAwakeMode.lidClosed, source: 'companion');
      await awake.setMode(StayAwakeMode.pluggedIn, source: 'companion');
      await settle();
      expect(os.forgets, 1);
      expect(os.holds.last, StayAwakeMode.pluggedIn);

      await awake.setMode(StayAwakeMode.off, source: 'companion');
      await settle();
      expect(awake.state, StayAwakeState.off);
      expect(os.releases, 1);
    },
  );

  test(
    'the Mac helper waiting for approval, and a failed hold, are told apart',
    () async {
      awake.setNeed('companion', true);
      await awake.restore();
      os.failure = StayAwakeFailure.needsApproval;
      await awake.setMode(StayAwakeMode.lidClosed, source: 'companion');
      await settle();
      expect(awake.state, StayAwakeState.needsApproval);
      await awake.openApproval();
      expect(os.approvals, 1);

      os.failure = null;
      awake.refresh();
      await settle();
      expect(awake.state, StayAwakeState.holding);

      os.failure = StayAwakeFailure.powercfgFailed;
      await awake.setMode(StayAwakeMode.pluggedIn, source: 'companion');
      await settle();
      expect(awake.state, StayAwakeState.failed);
      expect(awake.failure, StayAwakeFailure.powercfgFailed);
    },
  );

  test('a computer without a battery is not offered the lid, and a stored lid choice steps down', () async {
    os.battery = false;
    SharedPreferences.setMockInitialValues({
      'casama.stay_awake.mode': 'lid_closed',
    });
    awake.setNeed('server', true);
    await awake.restore();
    await settle();
    expect(awake.isLaptop, isFalse);
    expect(awake.mode, StayAwakeMode.pluggedIn);
    expect(os.holds, [StayAwakeMode.pluggedIn]);
  });

  test('nothing happens where it is not supported', () async {
    StayAwake.debugSupported = false;
    awake.setNeed('companion', true);
    await awake.restore();
    await awake.setMode(StayAwakeMode.pluggedIn, source: 'companion');
    await settle();
    expect(os.holds, isEmpty);
    expect(awake.mode, StayAwakeMode.off);
  });

  test(
    'Windows: the plugged-in value is read whatever the system language',
    () {
      const english = '''
Power Setting GUID: 5ca83367-6e45-459f-a27b-476b1d01c936  (Lid close action)
      Possible Setting Index: 000
      Possible Setting Friendly Name: Do nothing
      Possible Setting Index: 001
      Possible Setting Friendly Name: Sleep
    Current AC Power Setting Index: 0x00000001
    Current DC Power Setting Index: 0x00000001
''';
      const german = '''
    Minimaler möglicher Wert: 0x00000000
    Maximaler möglicher Wert: 0xffffffff
    Aktueller Wechselstrom-Einstellungsindex: 0x00000708
    Aktueller Gleichstrom-Einstellungsindex: 0x00000384
''';
      expect(WindowsStayAwake.acValueFrom(english), 1);
      expect(WindowsStayAwake.acValueFrom(german), 1800);
      expect(WindowsStayAwake.acValueFrom('nothing'), isNull);
    },
  );
}
