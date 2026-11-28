import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics.dart';
import '../../../core/haptics.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/action_buttons.dart';
import '../../../ui/app_card.dart';
import '../../../ui/glow_button.dart';
import '../../app_lock/confirm_identity.dart';

/// Native Phase 2 card for `permissions.request` overnight/task permission bundles
/// (docs/OVERNIGHT-PERMISSIONS-PLAN.md §3, §6).
///
/// Shows a checklist of the bot's planned actions with optional editable limits,
/// before-bed readiness checks, a hard guardrail note, and an end-time picker.
/// Never offers "Always allow".
class PermissionBundleCard extends ConsumerStatefulWidget {
  const PermissionBundleCard({
    super.key,
    required this.approvalId,
    required this.botId,
    required this.botName,
    required this.bundle,
    required this.surface,
    this.onDecided,
  });

  final String approvalId;
  final String botId;
  final String botName;
  final Map<String, dynamic> bundle;
  final ApprovalDecisionRequestSurfaceEnum surface;
  final ValueChanged<String>? onDecided;

  @override
  ConsumerState<PermissionBundleCard> createState() =>
      _PermissionBundleCardState();
}

class _EditableBundleItem {
  _EditableBundleItem({
    required this.matchKind,
    required this.matchValue,
    required this.why,
    required this.label,
    required this.recipients,
    required this.domains,
  });

  final String matchKind;
  final String matchValue;
  final String why;
  final String label;
  List<String> recipients;
  List<String> domains;
  bool selected = true;

  bool get canEditLimits =>
      matchValue == 'send' ||
      matchValue.contains('mail') ||
      matchValue.contains('email') ||
      recipients.isNotEmpty ||
      domains.isNotEmpty;

  String? get limitsSummary {
    final parts = <String>[];
    if (recipients.isNotEmpty) parts.add('only to ${recipients.join(', ')}');
    if (domains.isNotEmpty) parts.add('domains: ${domains.join(', ')}');
    return parts.isEmpty ? null : parts.join(' · ');
  }
}

class _PermissionBundleCardState extends ConsumerState<PermissionBundleCard> {
  late final List<_EditableBundleItem> _items;
  late final List<Map<String, dynamic>> _cannotAllow;
  late final List<Map<String, dynamic>> _readiness;
  late DateTime _until;
  late final DateTime _initialUntil;
  var _busy = false;
  var _edited = false;

  @override
  void initState() {
    super.initState();
    final rawItems = (widget.bundle['items'] as List?) ?? const [];
    _items = [
      for (final r in rawItems)
        if (r is Map)
          _EditableBundleItem(
            matchKind: '${r['match_kind'] ?? 'tool'}',
            matchValue: '${r['match_value'] ?? ''}',
            why: '${r['why'] ?? r['label'] ?? r['match_value'] ?? ''}',
            label: '${r['label'] ?? r['match_value'] ?? ''}',
            recipients: _stringList((r['target'] as Map?)?['recipients']),
            domains: _stringList((r['target'] as Map?)?['domains']),
          ),
    ];
    _cannotAllow = [
      for (final r in (widget.bundle['cannot_allow'] as List?) ?? const [])
        if (r is Map) Map<String, dynamic>.from(r),
    ];
    _readiness = [
      for (final r in (widget.bundle['readiness'] as List?) ?? const [])
        if (r is Map) Map<String, dynamic>.from(r),
    ];
    final parsed = DateTime.tryParse('${widget.bundle['until'] ?? ''}');
    _initialUntil = parsed ?? DateTime.now().add(const Duration(hours: 8));
    _until = _initialUntil;
  }

  static List<String> _stringList(Object? v) => v is List
      ? v.map((e) => '$e'.trim()).where((s) => s.isNotEmpty).toList()
      : <String>[];

  Future<void> _editLimits(_EditableBundleItem item) async {
    final l10n = context.l10n;
    final recCtrl = TextEditingController(text: item.recipients.join(', '));
    final domCtrl = TextEditingController(text: item.domains.join(', '));
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.bundleEditLimits),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              key: const Key('bundleRecipientsField'),
              controller: recCtrl,
              decoration: InputDecoration(labelText: l10n.bundleRecipientsHint),
            ),
            const SizedBox(height: AppSpace.sm),
            TextField(
              key: const Key('bundleDomainsField'),
              controller: domCtrl,
              decoration: InputDecoration(labelText: l10n.bundleDomainsHint),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (saved == true && mounted) {
      setState(() {
        item.recipients = recCtrl.text
            .split(',')
            .map((s) => s.trim().toLowerCase())
            .where((s) => s.contains('@'))
            .toList();
        item.domains = domCtrl.text
            .split(',')
            .map((s) => s.trim().toLowerCase())
            .where((s) => s.length >= 3)
            .toList();
        _edited = true;
      });
    }
    recCtrl.dispose();
    domCtrl.dispose();
  }

  Future<void> _decide(bool approve) async {
    if (!approve) Haptic.tap();
    if (approve &&
        (!await confirmIdentity(context, ref, approval: true) || !mounted)) {
      return;
    }
    setState(() => _busy = true);
    final selected = _items.where((it) => it.selected).toList();
    final bundlePayload = approve
        ? ApprovalDecisionRequestBundle(
            until: _until.toUtc(),
            items: [
              for (final it in selected)
                PermissionBundleItemDecision(
                  matchKind: PermissionBundleItemDecisionMatchKindEnum.values
                      .firstWhere(
                        (e) => e.value == it.matchKind,
                        orElse: () =>
                            PermissionBundleItemDecisionMatchKindEnum.tool,
                      ),
                  matchValue: it.matchValue,
                  target: (it.recipients.isNotEmpty || it.domains.isNotEmpty)
                      ? ActionRuleTarget(
                          recipients: it.recipients.isEmpty
                              ? null
                              : it.recipients,
                          domains: it.domains.isEmpty ? null : it.domains,
                        )
                      : null,
                ),
            ],
          )
        : null;
    final ok = await runGuarded(context, () async {
      await ref
          .read(backendProvider)
          .decideApproval(
            widget.approvalId,
            approve: approve,
            alwaysAllow: false,
            bundle:
                _edited ||
                    selected.length != _items.length ||
                    _until != _initialUntil
                ? bundlePayload
                : null,
            surface: widget.surface,
          );
      return true;
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok == true) {
      if (approve) Haptic.confirm();
      ref.invalidate(approvalsProvider);
      ref.invalidate(notificationsProvider);
      widget.onDecided?.call(approve ? 'approved' : 'denied');
    }
  }

  String _formatUntil(DateTime dt) {
    final local = dt.toLocal();
    final h = local.hour == 0
        ? 12
        : local.hour > 12
        ? local.hour - 12
        : local.hour;
    final m = local.minute.toString().padLeft(2, '0');
    final ampm = local.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final task = '${widget.bundle['task'] ?? ''}';
    final selectedCount = _items.where((it) => it.selected).length;
    final allSelected = selectedCount == _items.length;

    final now = DateTime.now();
    final timeChoices = <DateTime>[
      _initialUntil,
      for (final h in const [2, 4, 8, 12]) now.add(Duration(hours: h)),
    ];

    return AppCard(
      key: Key('bundleCard-${widget.approvalId}'),
      borderColor: scheme.primary.withValues(alpha: context.isDark ? 0.4 : 0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(LucideIcons.moon, size: 18, color: scheme.primary),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  l10n.bundleCardTitle(widget.botName),
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (task.isNotEmpty) ...[
            const SizedBox(height: AppSpace.xxs),
            Text(
              '"$task"',
              style: context.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpace.sm),
          Text(
            l10n.bundleCardSubtitle(widget.botName),
            style: context.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          for (final item in _items)
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: _busy
                  ? null
                  : () => setState(() {
                      item.selected = !item.selected;
                      _edited = true;
                    }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        key: Key('bundleItem-${item.matchValue}'),
                        value: item.selected,
                        onChanged: _busy
                            ? null
                            : (v) => setState(() {
                                item.selected = v ?? false;
                                _edited = true;
                              }),
                      ),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.why, style: context.textTheme.bodyMedium),
                          if (item.limitsSummary != null)
                            Text(
                              item.limitsSummary!,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (item.canEditLimits)
                      TextButton(
                        key: Key('editLimits-${item.matchValue}'),
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        onPressed: _busy ? null : () => _editLimits(item),
                        child: Text(l10n.edit),
                      ),
                  ],
                ),
              ),
            ),
          if (_readiness.isNotEmpty || _cannotAllow.isNotEmpty) ...[
            const SizedBox(height: AppSpace.sm),
            Text(
              l10n.bundleStillNeedsYou,
              style: context.textTheme.labelMedium?.copyWith(
                color: colors.warning,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpace.xxs),
            for (final issue in _readiness)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.triangleAlert,
                      size: 15,
                      color: colors.warning,
                    ),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Text(
                        '${issue['message'] ?? ''}',
                        style: context.textTheme.bodySmall,
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                      ),
                      onPressed: () {
                        final kind = '${issue['kind'] ?? 'connect'}';
                        Analytics.log('permission_bundle_fix', {'kind': kind});
                        if (kind == 'connect') {
                          context.pushOnce('/integrations');
                        } else if (kind == 'plan') {
                          context.pushOnce('/settings/billing');
                        } else {
                          context.pushOnce('/bots/${widget.botId}');
                        }
                      },
                      child: Text(switch ('${issue['kind'] ?? ''}') {
                        'plan' => l10n.bundleFixPlans,
                        'keep_awake' => l10n.bundleFixKeepAwake,
                        _ => l10n.bundleFixConnect,
                      }),
                    ),
                  ],
                ),
              ),
            for (final item in _cannotAllow)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.lock,
                      size: 14,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Text(
                        '${item['message'] ?? item['item'] ?? ''}',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: AppSpace.sm),
          Text(
            l10n.bundleNeverNote(widget.botName),
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpace.sm),
          Row(
            children: [
              Text(
                l10n.bundleAllowedUntil,
                style: context.textTheme.labelMedium,
              ),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: DropdownButtonFormField<int>(
                  key: const Key('bundleUntilPicker'),
                  initialValue: 0,
                  isDense: true,
                  items: [
                    DropdownMenuItem(
                      value: 0,
                      child: Text(_formatUntil(timeChoices[0])),
                    ),
                    for (var i = 1; i < timeChoices.length; i++)
                      DropdownMenuItem(
                        value: i,
                        child: Text(
                          '${_formatUntil(timeChoices[i])} (${l10n.bundleHoursOption(const [2, 4, 8, 12][i - 1])})',
                        ),
                      ),
                  ],
                  onChanged: _busy
                      ? null
                      : (idx) {
                          if (idx == null) return;
                          setState(() {
                            _until = timeChoices[idx];
                            _edited = true;
                          });
                        },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.md),
          ActionButtons(
            actions: [
              OutlinedButton(
                key: const Key('bundleDeny'),
                onPressed: _busy ? null : () => _decide(false),
                child: Text(l10n.notNow),
              ),
              GlowButton(
                key: const Key('bundleApprove'),
                onPressed: _busy || selectedCount == 0
                    ? null
                    : () => _decide(true),
                child: Text(
                  allSelected
                      ? l10n.bundleAllowAllAndStart
                      : l10n.bundleAllowSelected(selectedCount),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
