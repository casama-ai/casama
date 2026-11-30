import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/form_sheet.dart';
import 'app_lock.dart';
import 'lock_screen.dart';
import 'pin_store.dart';

/// Turns the app lock on (D-375): picks this device's way to unlock, checks it once (or sets the
/// PIN), and saves. True when it's on.
Future<bool> turnOnAppLock(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final unlockers = ref.read(unlockersProvider);
  final lock = ref.read(appLockProvider.notifier);
  final backend = ref.read(backendProvider);
  final passkeysOn = (await ref.read(authMethodsProvider.future)).passkeys;
  var method = await unlockers.bestMethod(passkeysOn: passkeysOn);
  // Windows locks with the Casama PIN: Windows Hello's prompt can't be closed from the app.
  if (method == LockMethod.device && noSystemIdentityPrompt) method = LockMethod.pin;
  if (!context.mounted) return false;
  switch (method) {
    case null:
      showMessage(context, l10n.appLockNoWayHere);
      return false;
    case LockMethod.device:
      final result = await lock.prompt(
        () => unlockers.device(l10n.appLockTurnOnReason),
      );
      if (!context.mounted) return false;
      if (result != UnlockResult.ok) {
        if (result != UnlockResult.cancelled) {
          showMessage(context, l10n.appLockNotChecked);
        }
        return false;
      }
    case LockMethod.pin:
      final pin = await showPinSetup(context);
      if (pin == null || !context.mounted) return false;
      if (!await PinStore.save(pin)) {
        if (context.mounted) showMessage(context, l10n.appLockPinNotSaved);
        return false;
      }
    case LockMethod.passkey:
      // A passkey has to exist first; making one checks the person too.
      final existing = await runGuarded(context, backend.passkeys);
      if (existing == null || !context.mounted) return false;
      if (existing.isEmpty) {
        final added = await runGuarded(context, backend.addPasskey);
        if (added != true || !context.mounted) return false;
      }
      final result = await runGuarded(
        context,
        () => lock.prompt(() => unlockers.passkey(backend.confirmWithPasskey)),
      );
      if (!context.mounted) return false;
      if (result != UnlockResult.ok) {
        if (result != null && result != UnlockResult.cancelled) {
          showMessage(context, l10n.appLockNotChecked);
        }
        return false;
      }
  }
  final settings = ref.read(appLockSettingsProvider);
  await ref
      .read(appLockSettingsProvider.notifier)
      .save(
        settings.copyWith(
          enabled: true,
          method: method,
          userId: backend.userId,
        ),
      );
  return true;
}

/// Whether this device never opens the system's own identity prompt (Windows Hello) for the app
/// lock or a risky action. Windows Hello's "Making sure it's you" prompt disables the whole Casama
/// window until it's answered at the PC: it can't be cancelled from the app (local_auth_windows
/// keeps no handle to it and its `stopAuthentication` answers false), Esc, Cancel and UI Automation
/// didn't close it, Casama ignored a normal close, and it stayed up for minutes after the process
/// was ended (the customer's build 117 report on Allow, build 128 on Take Control). The rule:
/// never block the app behind a system identity prompt.
bool get noSystemIdentityPrompt => !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

/// How long a check before a risky action waits for an answer before it closes itself, doing
/// nothing. Shorter in tests.
@visibleForTesting
Duration identityCheckTimeout = const Duration(minutes: 2);

/// Asks the person to prove it's them again before a risky action (D-375): deleting the account,
/// new keys, billing changes, exports, approving a high-risk request, taking over a computer.
/// Uses the app lock's way when it's on; otherwise this device's own unlock, a passkey on the web
/// when the person has one, or nothing where there's nothing to ask with. Off when the person
/// turned "Confirm risky actions" off, unless [always] (changing the lock itself). True to go
/// ahead.
///
/// On Windows it never opens Windows Hello ([noSystemIdentityPrompt]): it asks this device's
/// Casama PIN when one is set, and otherwise an in-app confirmation that says why it's asking.
/// Both are Casama's own sheets: Esc, Cancel or a tap outside close them, and they close by
/// themselves after [identityCheckTimeout]. [approval] marks Allow on a bot's high-risk approval
/// and [action] names the action for analytics (`take_control`); the in-app wording follows them.
Future<bool> confirmIdentity(
  BuildContext context,
  WidgetRef ref, {
  bool always = false,
  bool approval = false,
  String? action,
}) async {
  final settings = ref.read(appLockSettingsProvider);
  if (!settings.askBeforeRisky && !always) return true;
  final l10n = context.l10n;
  final unlockers = ref.read(unlockersProvider);
  final lock = ref.read(appLockProvider.notifier);
  final backend = ref.read(backendProvider);
  final locked = settings.activeFor(backend.userId);
  final kind = action ?? (approval ? 'approval' : always ? 'app_lock' : 'other');
  void logResult(String result, String method) =>
      Analytics.log('identity_check_result', {'result': result, 'method': method, 'action': kind});
  LockMethod? method;
  if (locked) {
    method = settings.method;
  } else if (kIsWeb) {
    if ((await ref.read(authMethodsProvider.future)).passkeys) {
      try {
        if ((await backend.passkeys()).isNotEmpty) method = LockMethod.passkey;
      } catch (_) {}
    }
  } else if (await unlockers.deviceAvailable()) {
    method = LockMethod.device;
  } else if (await unlockers.pinSet()) {
    method = LockMethod.pin;
  }
  if (method == LockMethod.device && noSystemIdentityPrompt) {
    method = await unlockers.pinSet() ? LockMethod.pin : null;
    if (!context.mounted) return false;
    if (method == null) {
      final answer = await showAdaptiveSheet<_InAppAnswer>(
        context: context,
        dialogMaxWidth: 460,
        builder: (_) => _InAppConfirmSheet(
          title: approval ? l10n.approvalConfirmTitle : l10n.appLockConfirmTitle,
          body: approval
              ? l10n.approvalConfirmBody
              : kind == 'take_control'
              ? l10n.identityConfirmTakeControlBody
              : l10n.identityConfirmBody,
          confirmLabel: approval ? l10n.approvalConfirmAllow : l10n.identityConfirmContinue,
        ),
      );
      final ok = answer == _InAppAnswer.confirmed;
      logResult(switch (answer) {
        _InAppAnswer.confirmed => 'confirmed',
        _InAppAnswer.timedOut => 'timed_out',
        null => 'cancelled',
      }, 'in_app');
      if (ok) Haptic.confirm();
      if (answer == _InAppAnswer.timedOut && context.mounted) {
        showMessage(context, l10n.identityCheckTimedOut);
      }
      return ok;
    }
  }
  // Nothing on this device to ask with.
  if (method == null) return true;
  if (!context.mounted) return false;
  final UnlockResult? result;
  var timedOut = false;
  switch (method) {
    case LockMethod.device:
      result = await lock.prompt(
        () => unlockers.device(l10n.appLockConfirmReason),
      );
    case LockMethod.passkey:
      result = await runGuarded(
        context,
        () => lock.prompt(() => unlockers.passkey(backend.confirmWithPasskey)),
      );
    case LockMethod.pin:
      result = await showAdaptiveSheet<UnlockResult>(
        context: context,
        builder: (_) => _PinCheckSheet(onTimeout: () => timedOut = true),
      );
  }
  final via = switch (method) {
    LockMethod.device => 'os',
    LockMethod.passkey => 'passkey',
    LockMethod.pin => 'pin',
  };
  logResult(switch (result) {
    UnlockResult.ok => 'confirmed',
    UnlockResult.failed => 'failed',
    UnlockResult.unavailable => 'unavailable',
    UnlockResult.cancelled || null => timedOut ? 'timed_out' : 'cancelled',
  }, via);
  if (!context.mounted) return false;
  switch (result) {
    case UnlockResult.ok:
      Haptic.confirm();
      return true;
    // The lock is off and this device can't check right now: nothing to ask with.
    case UnlockResult.unavailable when !locked:
      return true;
    case UnlockResult.failed || UnlockResult.unavailable:
      Haptic.reject();
      showMessage(context, l10n.appLockNotChecked);
      return false;
    case UnlockResult.cancelled || null:
      if (timedOut) showMessage(context, l10n.identityCheckTimedOut);
      return false;
  }
}

enum _InAppAnswer { confirmed, timedOut }

/// The in-app "Confirm it's you" on Windows: says why it's asking, closes on Cancel, Esc or a tap
/// outside (null), and by itself after [identityCheckTimeout].
class _InAppConfirmSheet extends StatefulWidget {
  const _InAppConfirmSheet({required this.title, required this.body, required this.confirmLabel});
  final String title;
  final String body;
  final String confirmLabel;

  @override
  State<_InAppConfirmSheet> createState() => _InAppConfirmSheetState();
}

class _InAppConfirmSheetState extends State<_InAppConfirmSheet> {
  Timer? _timeout;

  @override
  void initState() {
    super.initState();
    _timeout = Timer(identityCheckTimeout, () {
      if (mounted) Navigator.of(context).pop(_InAppAnswer.timedOut);
    });
  }

  @override
  void dispose() {
    _timeout?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FormSheet(
    icon: LucideIcons.shieldAlert,
    title: widget.title,
    subtitle: widget.body,
    submitLabel: widget.confirmLabel,
    submitKey: const Key('approvalConfirmAllow'),
    onSubmit: () => Navigator.of(context).pop(_InAppAnswer.confirmed),
    children: const [],
  );
}

/// Choose a PIN, then enter it again. The PIN, or null when the person closed the sheet.
/// [subtitle] replaces the app lock's line (the admin PIN, D-452).
Future<String?> showPinSetup(BuildContext context, {String? subtitle}) =>
    showAdaptiveSheet<String>(
      context: context,
      builder: (_) => _PinSetupSheet(subtitle: subtitle),
    );

class _PinSetupSheet extends StatefulWidget {
  const _PinSetupSheet({this.subtitle});
  final String? subtitle;

  @override
  State<_PinSetupSheet> createState() => _PinSetupSheetState();
}

class _PinSetupSheetState extends State<_PinSetupSheet> {
  final _field = TextEditingController();
  String? _first;
  var _mismatch = false;

  /// Bumped on each mismatch, to shake the boxes once.
  var _mismatches = 0;

  @override
  void initState() {
    super.initState();
    _field.addListener(_changed);
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  void _entered(String pin) {
    final first = _first;
    if (first == null) {
      setState(() {
        _first = pin;
        _mismatch = false;
        _field.clear();
      });
    } else if (first == pin) {
      Navigator.of(context).pop(pin);
    } else {
      Haptic.reject();
      setState(() {
        _first = null;
        _mismatch = true;
        _mismatches++;
        _field.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final again = _first != null;
    return FormSheet(
      icon: LucideIcons.keyRound,
      title: again ? l10n.appLockPinAgainTitle : l10n.appLockPinSetupTitle,
      subtitle: widget.subtitle ?? l10n.appLockPinSetupBody,
      submitLabel: l10n.appLockPinNext,
      onSubmit: _field.text.length == PinStore.length
          ? () => _entered(_field.text)
          : null,
      footer: _mismatch
          ? FormNote(l10n.appLockPinMismatch, color: context.colorScheme.error)
          : null,
      children: [
        // A new field for the second entry, so the keyboard and focus start fresh. Two entries
        // that don't match shake the boxes.
        TweenAnimationBuilder<double>(
          key: ValueKey(_mismatches),
          tween: Tween(begin: _mismatches == 0 ? 1 : 0, end: 1),
          duration: AppMotion.of(context, const Duration(milliseconds: 420)),
          builder: (context, t, child) => Transform.translate(
            offset: Offset(math.sin(t * math.pi * 5) * (1 - t) * 8, 0),
            child: child,
          ),
          child: PinField(
            key: ValueKey(again ? 'appLockPinAgain' : 'appLockPinNew'),
            controller: _field,
            onComplete: _entered,
          ),
        ),
      ],
    );
  }
}

/// The PIN before a risky action: answers [UnlockResult.ok] once it's right.
class _PinCheckSheet extends ConsumerStatefulWidget {
  const _PinCheckSheet({this.onTimeout});

  /// Called when the sheet closes itself after [identityCheckTimeout].
  final VoidCallback? onTimeout;

  @override
  ConsumerState<_PinCheckSheet> createState() => _PinCheckSheetState();
}

class _PinCheckSheetState extends ConsumerState<_PinCheckSheet> {
  final _field = TextEditingController();
  var _busy = false;
  var _wrong = 0;
  Timer? _timeout;

  @override
  void initState() {
    super.initState();
    _field.addListener(_changed);
    _timeout = Timer(identityCheckTimeout, () {
      if (!mounted) return;
      widget.onTimeout?.call();
      Navigator.of(context).pop(UnlockResult.cancelled);
    });
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _timeout?.cancel();
    _field.dispose();
    super.dispose();
  }

  Future<void> _check(String pin) async {
    if (_busy) return;
    setState(() => _busy = true);
    final result = await ref.read(unlockersProvider).pin(pin);
    if (!mounted) return;
    if (result == UnlockResult.ok || result == UnlockResult.unavailable) {
      Navigator.of(context).pop(result);
      return;
    }
    Haptic.reject();
    _wrong++;
    if (_wrong >= maxPinFailures) {
      Navigator.of(context).pop(UnlockResult.failed);
      return;
    }
    setState(() {
      _busy = false;
      _field.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.shieldCheck,
      title: l10n.appLockConfirmTitle,
      submitLabel: l10n.appLockPinNext,
      busy: _busy,
      onSubmit: _field.text.length == PinStore.length
          ? () => _check(_field.text)
          : null,
      footer: _wrong > 0
          ? FormNote(
              l10n.appLockPinWrong(maxPinFailures - _wrong),
              color: context.colorScheme.error,
            )
          : null,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: AppSpace.xs),
          child: PinField(
            key: const Key('appLockPinCheck'),
            controller: _field,
            enabled: !_busy,
            onComplete: _check,
          ),
        ),
      ],
    );
  }
}
