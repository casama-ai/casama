import 'package:flutter/foundation.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import '../../ui/segmented.dart';
import 'stay_awake.dart';
import 'stay_awake_platform.dart';

/// "Keep this computer awake": Off, Plugged in, Lid closed (laptops), and a line saying what is
/// happening now. [source] goes with the analytics events (companion, link_sheet, link_setup).
class StayAwakeCard extends StatefulWidget {
  const StayAwakeCard({super.key, required this.source});

  final String source;

  @override
  State<StayAwakeCard> createState() => _StayAwakeCardState();
}

class _StayAwakeCardState extends State<StayAwakeCard>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Analytics.log('keep_awake_offer_shown', {'source': widget.source});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from System Settings: the person may have just allowed the helper.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        StayAwake.instance.state == StayAwakeState.needsApproval) {
      StayAwake.instance.refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final awake = StayAwake.instance;
    return ListenableBuilder(
      listenable: awake,
      builder: (context, _) {
        final scheme = context.colorScheme;
        final modes = [
          StayAwakeMode.off,
          StayAwakeMode.pluggedIn,
          if (awake.isLaptop || awake.mode == StayAwakeMode.lidClosed)
            StayAwakeMode.lidClosed,
        ];
        final (note, icon, color) = switch (awake.state) {
          StayAwakeState.off => (l10n.stayAwakeHelpOff, LucideIcons.info, null),
          StayAwakeState.notNeeded => (
            l10n.stayAwakeNotNeeded,
            LucideIcons.pause,
            null,
          ),
          StayAwakeState.holding when awake.mode == StayAwakeMode.lidClosed => (
            l10n.stayAwakeHoldingLid,
            LucideIcons.circleCheck,
            context.appColors.working,
          ),
          StayAwakeState.holding => (
            l10n.stayAwakeHoldingPlugged,
            LucideIcons.circleCheck,
            context.appColors.working,
          ),
          StayAwakeState.pausedOnBattery => (
            l10n.stayAwakePaused,
            LucideIcons.batteryMedium,
            context.appColors.waiting,
          ),
          StayAwakeState.needsApproval => (
            l10n.stayAwakeNeedsApproval,
            LucideIcons.shieldCheck,
            context.appColors.waiting,
          ),
          StayAwakeState.failed
              when awake.failure == StayAwakeFailure.helperMissing =>
            (
              l10n.stayAwakeHelperMissing,
              LucideIcons.triangleAlert,
              context.appColors.waiting,
            ),
          StayAwakeState.failed => (
            l10n.stayAwakeFailed,
            LucideIcons.triangleAlert,
            scheme.error,
          ),
        };
        return AppCard(
          key: const Key('stayAwakeCard'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.coffee, size: 20, color: scheme.primary),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Text(
                      l10n.stayAwakeTitle,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.md),
              AppSegmentedControl<StayAwakeMode>(
                key: const Key('stayAwakeMode'),
                values: modes,
                labels: {
                  StayAwakeMode.off: l10n.stayAwakeOff,
                  StayAwakeMode.pluggedIn: l10n.stayAwakePluggedIn,
                  StayAwakeMode.lidClosed: l10n.stayAwakeLidClosed,
                },
                groupValue: awake.mode,
                onValueChanged: (m) => awake.setMode(m, source: widget.source),
              ),
              const SizedBox(height: AppSpace.md),
              FormNote(
                note,
                key: const Key('stayAwakeNote'),
                icon: icon,
                color: color,
              ),
              if (awake.state == StayAwakeState.needsApproval &&
                  defaultTargetPlatform == TargetPlatform.macOS)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    key: const Key('stayAwakeApprove'),
                    onPressed: awake.openApproval,
                    icon: const Icon(LucideIcons.settings, size: 18),
                    label: Text(l10n.stayAwakeOpenLoginItems),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// A row that names the current choice and opens [StayAwakeCard] in a sheet (the Link sheet and
/// the server setup, where a whole card would crowd the page).
class StayAwakeTile extends StatelessWidget {
  const StayAwakeTile({super.key, required this.source});

  final String source;

  static String label(BuildContext context, StayAwakeMode m) => switch (m) {
    StayAwakeMode.off => context.l10n.stayAwakeOff,
    StayAwakeMode.pluggedIn => context.l10n.stayAwakePluggedIn,
    StayAwakeMode.lidClosed => context.l10n.stayAwakeLidClosed,
  };

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: StayAwake.instance,
    builder: (context, _) => GroupedTile(
      icon: LucideIcons.coffee,
      title: context.l10n.stayAwakeTitle,
      subtitle: label(context, StayAwake.instance.mode),
      onTap: () => showAdaptiveSheet<void>(
        context: context,
        builder: (context) => Padding(
          padding: const EdgeInsets.all(AppSpace.lg),
          child: StayAwakeCard(source: source),
        ),
      ),
    ),
  );
}
