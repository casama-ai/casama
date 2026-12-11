import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/billing/paywall.dart' show PaywallState;
import '../../features/voice/active_call.dart' show activeCallProvider;
import '../../features/welcome/first_value_gate.dart' show FirstRunOverlayState;
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_tokens.dart';
import '../remote_config.dart' show announcementShowing;
import '../../ui/app_card.dart' show GroupedTile;
import 'app_update.dart';

/// The nudge over the home shell (docs/UPDATE-PROMPTS-PLAN.md D3, D4): "A new version of Casama
/// is ready", "Restart to update", or on the web "Casama was updated · Reload". Never over a
/// call, onboarding, the paywall or an announcement; it also tells the web whether something
/// covers the shell, so the tab never reloads under an open form.
class UpdateNudgeGate extends ConsumerWidget {
  const UpdateNudgeGate({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final covered = !(ModalRoute.of(context)?.isCurrent ?? true);
    // Set after this frame: a listener may rebuild.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => updateShellCovered.value = covered,
    );
    final update = ref.watch(appUpdateProvider);
    final inCall = ref.watch(activeCallProvider).live != null;
    return ValueListenableBuilder<bool>(
      valueListenable: announcementShowing,
      child: child,
      builder: (context, announcement, child) {
        final web = update.kind == InstallKind.web;
        final show =
            !inCall &&
            !announcement &&
            !FirstRunOverlayState.covered &&
            !PaywallState.active &&
            (web ? update.webChip : update.nudge && update.offer != null);
        final kind = web
            ? UpdatePromptKind.webChip
            : (update.offer?.downloaded == true
                  ? UpdatePromptKind.restartBanner
                  : UpdatePromptKind.banner);
        // Always the same Stack, so the banner coming and going never rebuilds the shell under it.
        return Stack(
          fit: StackFit.expand,
          children: [
            child!,
            if (show)
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: SafeArea(
                  bottom: false,
                  child: UpdateBanner(key: ValueKey(kind), kind: kind),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// The banner itself.
class UpdateBanner extends ConsumerStatefulWidget {
  const UpdateBanner({super.key, required this.kind});
  final UpdatePromptKind kind;

  @override
  ConsumerState<UpdateBanner> createState() => _UpdateBannerState();
}

class _UpdateBannerState extends ConsumerState<UpdateBanner> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(appUpdateProvider.notifier).promptShown(widget.kind);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final controller = ref.read(appUpdateProvider.notifier);
    final (title, action) = switch (widget.kind) {
      UpdatePromptKind.webChip => (l10n.updateWebUpdated, l10n.updateReload),
      UpdatePromptKind.restartBanner => (
        l10n.updateDownloaded,
        l10n.updateRestart,
      ),
      _ => (l10n.updateBannerTitle, l10n.update),
    };
    final fg = scheme.onPrimaryContainer;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.md,
        AppSpace.sm,
        AppSpace.md,
        0,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Material(
            key: Key('updateBanner-${widget.kind.value}'),
            color: scheme.primaryContainer,
            elevation: 3,
            borderRadius: BorderRadius.circular(AppRadius.card),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpace.md,
                AppSpace.xs,
                AppSpace.xs,
                AppSpace.xs,
              ),
              child: Row(
                children: [
                  Icon(
                    widget.kind == UpdatePromptKind.webChip
                        ? LucideIcons.refreshCw
                        : LucideIcons.download,
                    size: 20,
                    color: fg,
                  ),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Text(
                      title,
                      style: text.titleSmall?.copyWith(color: fg),
                    ),
                  ),
                  TextButton(
                    key: const Key('updateBannerAction'),
                    onPressed: () => controller.update(widget.kind),
                    style: TextButton.styleFrom(foregroundColor: fg),
                    child: Text(action),
                  ),
                  if (widget.kind != UpdatePromptKind.webChip)
                    TextButton(
                      key: const Key('updateBannerLater'),
                      onPressed: () => controller.later(widget.kind),
                      style: TextButton.styleFrom(foregroundColor: fg),
                      child: Text(l10n.notNow),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Update available" at the top of Settings while a newer build waits, Later or not (D3).
class UpdateSettingsRow extends ConsumerStatefulWidget {
  const UpdateSettingsRow({super.key});

  @override
  ConsumerState<UpdateSettingsRow> createState() => _UpdateSettingsRowState();
}

class _UpdateSettingsRowState extends ConsumerState<UpdateSettingsRow> {
  @override
  Widget build(BuildContext context) {
    final update = ref.watch(appUpdateProvider);
    final offer = update.offer;
    if (offer == null || update.kind.storeManaged) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref
            .read(appUpdateProvider.notifier)
            .promptShown(UpdatePromptKind.settingsRow);
      }
    });
    final web = update.kind == InstallKind.web;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: GroupedTile(
        key: const Key('updateSettingsRow'),
        icon: web ? LucideIcons.refreshCw : LucideIcons.download,
        title: web
            ? l10n.updateWebUpdated
            : (offer.downloaded
                  ? l10n.updateDownloaded
                  : l10n.updateNewVersion),
        subtitle: offer.label == null ? null : l10n.updateReady(offer.label!),
        showChevron: true,
        onTap: () => ref
            .read(appUpdateProvider.notifier)
            .update(UpdatePromptKind.settingsRow),
      ),
    );
  }
}
