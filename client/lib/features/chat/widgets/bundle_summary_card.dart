import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/analytics.dart';
import '../../../core/haptics.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/app_card.dart';
import '../../app_lock/confirm_identity.dart';
import '../chat_controller.dart';
import 'chat_look.dart';

/// The morning summary of a run that worked under a permission bundle
/// (docs/OVERNIGHT-PERMISSIONS-PLAN.md §5.6): what it did on its own, and each
/// step that waited, with Approve & finish. Approving starts a follow-up run in
/// this chat that does the step (the server's `startWaitedStep`).
class BundleSummaryCard extends ConsumerStatefulWidget {
  const BundleSummaryCard({super.key, required this.entry});

  final BundleSummaryEntry entry;

  @override
  ConsumerState<BundleSummaryCard> createState() => _BundleSummaryCardState();
}

class _BundleSummaryCardState extends ConsumerState<BundleSummaryCard> {
  static const _shownDone = 5;
  var _showAll = false;
  final _busy = <String>{};
  final _approved = <String>{};

  @override
  void initState() {
    super.initState();
    Analytics.log('bundle_summary_opened', {
      'steps_done': widget.entry.stepsDone,
      'steps_waited': widget.entry.waited.length,
    });
  }

  Future<void> _approve(String approvalId) async {
    if (!await confirmIdentity(context, ref, approval: true) || !mounted) {
      return;
    }
    setState(() => _busy.add(approvalId));
    final ok = await runGuarded(context, () async {
      await ref.read(backendProvider).decideApproval(approvalId, approve: true);
      return true;
    });
    if (!mounted) return;
    setState(() {
      _busy.remove(approvalId);
      if (ok == true) _approved.add(approvalId);
    });
    if (ok == true) {
      Haptic.confirm();
      ref.invalidate(approvalsProvider);
      ref.invalidate(notificationsProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final e = widget.entry;
    final total = e.stepsDone + e.waited.length;
    final done = _showAll ? e.doneItems : e.doneItems.take(_shownDone).toList();
    final muted = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return ChatLook.constrain(
      AppCard(
        key: Key('bundleSummary-${e.runId}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.sunrise, size: 18, color: colors.positive),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  l10n.bundleSummaryTitle(e.stepsDone, total),
                  style: context.textTheme.titleSmall,
                ),
              ),
            ],
          ),
          if (done.isNotEmpty) const SizedBox(height: AppSpace.sm),
          for (final item in done)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.check, size: 14, color: colors.positive),
                  const SizedBox(width: AppSpace.xs),
                  Expanded(
                    child: Text(item, style: context.textTheme.bodySmall),
                  ),
                ],
              ),
            ),
          if (!_showAll && e.doneItems.length > _shownDone)
            TextButton(
              key: const Key('bundleSummaryShowAll'),
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
              ),
              onPressed: () => setState(() => _showAll = true),
              child: Text(l10n.bundleSummaryShowAll(e.doneItems.length)),
            ),
          const SizedBox(height: AppSpace.sm),
          if (e.waited.isEmpty)
            Text(l10n.bundleSummaryNothingWaited, style: muted)
          else ...[
            Text(
              l10n.bundleSummaryWaitedHeader,
              style: context.textTheme.labelLarge,
            ),
            const SizedBox(height: AppSpace.xs),
            for (final (id, what) in e.waited)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.xs),
                child: Row(
                  children: [
                    Icon(LucideIcons.pause, size: 14, color: colors.waiting),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Text(what, style: context.textTheme.bodySmall),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    if (_approved.contains(id))
                      Flexible(
                        child: Text(
                          l10n.bundleSummaryApproved,
                          style: muted?.copyWith(color: colors.positive),
                        ),
                      )
                    else
                      FilledButton.tonal(
                        key: Key('bundleApproveFinish-$id'),
                        style: FilledButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                        onPressed: _busy.contains(id)
                            ? null
                            : () => unawaited(_approve(id)),
                        child: Text(l10n.bundleSummaryApproveFinish),
                      ),
                  ],
                ),
              ),
          ],
        ],
      ),
      ),
    );
  }
}
