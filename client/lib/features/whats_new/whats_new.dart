import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/app_update/app_update.dart' show readCurrentBuild;
import '../../core/push.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/form_sheet.dart';
import '../billing/paywall.dart' show PaywallState;
import '../settings/name_step.dart';
import '../welcome/first_value_gate.dart' show FirstRunOverlayState;
import '../welcome/heard_from_step.dart' show heardFromFirstRunProvider;

/// What changed for people, keyed by the first build that carries it, in plain words: what someone
/// will notice, not how it was built (CHANGELOG.md is the developers' record). Builds are the key
/// because every release keeps version 0.1.0 (docs/UPDATE-PROMPTS-PLAN.md D14). Not every build
/// needs lines; add an entry when a build brings something worth telling, each line a string in
/// app_en.arb named `whatsNew<build><Topic>`. The build-0 lines predate this and never show.
Map<int, List<String>> whatsNewByBuild(AppLocalizations l10n) => {
  162: [l10n.whatsNew162Updates],
  0: [l10n.whatsNew010Calls, l10n.whatsNew010Looks, l10n.whatsNew010AboutYou, l10n.whatsNew010SignIn, l10n.whatsNew010Sites],
};

/// The build whose lines were shown last, or the build first opened.
const whatsNewSeenKey = 'whatsNew.lastSeenBuild';

/// Where version-keyed installs (before builds were the key) start: they had seen up to here.
const _legacySeenKey = 'whatsNew.lastSeenVersion';
const _lastVersionKeyedBuild = 161;

/// The lines of every build after [lastSeen] up to and including [current], newest first, so
/// someone who skipped updates sees all they missed.
List<String> unseenChanges({required int lastSeen, required int current, required Map<int, List<String>> changelog}) {
  final builds = changelog.keys.where((b) => b > lastSeen && b <= current).toList()..sort((a, b) => b.compareTo(a));
  return [for (final b in builds) ...changelog[b]!];
}

/// Shows what's new once, the first time the signed-in app opens after an update. Never on a fresh
/// install (the version is only remembered), never over sign-in, the welcome chat or onboarding
/// (it wraps only the signed-in shell), and not over the name or notifications pages or another
/// sheet: then it waits for the next open.
class WhatsNewGate extends ConsumerStatefulWidget {
  const WhatsNewGate({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<WhatsNewGate> createState() => _WhatsNewGateState();
}

class _WhatsNewGateState extends ConsumerState<WhatsNewGate> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Let the first screen settle before anything slides over it.
    _timer = Timer(const Duration(milliseconds: 800), _check);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _check() async {
    if (!mounted) return;
    final l10n = context.l10n;
    try {
      final info = await PackageInfo.fromPlatform();
      final current = await readCurrentBuild();
      if (current == null) return;
      final prefs = await SharedPreferences.getInstance();
      final lastSeen = prefs.getInt(whatsNewSeenKey) ?? (prefs.getString(_legacySeenKey) != null ? _lastVersionKeyedBuild : null);
      final lines = lastSeen == null ? const <String>[] : unseenChanges(lastSeen: lastSeen, current: current, changelog: whatsNewByBuild(l10n));
      // A fresh install (nothing seen yet), the same build, or an update with no lines.
      if (lines.isEmpty) {
        if (lastSeen != current) await prefs.setInt(whatsNewSeenKey, current);
        return;
      }
      if (!mounted) return;
      // Not over first-run onboarding, notifications, the paywall, or another sheet: next open instead.
      if ((ref.read(nameStepNeededProvider) ?? false) ||
          ref.read(pushProvider).needsAsk.value ||
          ref.read(heardFromFirstRunProvider) ||
          FirstRunOverlayState.covered ||
          PaywallState.active) {
        return;
      }
      if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
      // Seen the moment it shows, so it never comes back for this version.
      await prefs.setInt(whatsNewSeenKey, current);
      if (!mounted) return;
      await showWhatsNew(context, version: '${info.version} ($current)', lines: lines);
    } catch (_) {
      // No version or preferences (widget tests, a locked keychain): nothing to show.
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The list of what's new in [version], in the app's adaptive sheet (a sheet on phones, a dialog on
/// larger windows).
Future<void> showWhatsNew(BuildContext context, {required String version, required List<String> lines}) {
  final l10n = context.l10n;
  return showAdaptiveSheet<void>(
    context: context,
    dialogMaxWidth: 460,
    builder: (c) => FormSheet(
      key: const Key('whatsNewSheet'),
      icon: LucideIcons.sparkles,
      art: 'whatsnew',
      title: l10n.whatsNewTitle(version),
      subtitle: l10n.whatsNewSubtitle,
      submitLabel: l10n.whatsNewGotIt,
      submitKey: const Key('whatsNewDone'),
      showCancel: false,
      onSubmit: () => Navigator.pop(c),
      children: [for (final line in lines) _Line(line)],
    ),
  );
}

class _Line extends StatelessWidget {
  const _Line(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Icon(LucideIcons.check, size: 18, color: context.colorScheme.primary),
      ),
      const SizedBox(width: AppSpace.sm),
      Expanded(child: Text(text, style: context.textTheme.bodyLarge?.copyWith(height: 1.4))),
    ],
  );
}
