import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import '../../ui/segmented.dart';
import 'abuse_tab.dart';
import 'reports_tab.dart';
import 'ui/admin_ui.dart';

final _abuseSettingsProvider = FutureProvider.autoDispose<AntiAbuseSettings>(
  (ref) => ref.watch(backendProvider).adminAbuseSettings(),
);

final _abuseOverridesProvider = FutureProvider.autoDispose<List<AbuseOverride>>(
  (ref) => ref.watch(backendProvider).adminAbuseOverrides(),
);

/// Admin → Trust & Safety (ADMIN-CONSOLE-V2-PLAN):
/// unifies Content Reports & Links, Abuse Events & Clusters, and Anti-Abuse Rules & Overrides.
class TrustSafetyTab extends StatefulWidget {
  const TrustSafetyTab({super.key, this.initialSubTab});
  final String? initialSubTab;

  @override
  State<TrustSafetyTab> createState() => _TrustSafetyTabState();
}

class _TrustSafetyTabState extends State<TrustSafetyTab> {
  static const _tabs = ['reports', 'abuse', 'rules'];

  late String _sub = _tabs.contains(widget.initialSubTab) ? widget.initialSubTab! : 'reports';

  @override
  void didUpdateWidget(TrustSafetyTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSubTab != oldWidget.initialSubTab && _tabs.contains(widget.initialSubTab)) {
      setState(() => _sub = widget.initialSubTab!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpace.gutter, AppSpace.sm, AppSpace.gutter, 0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: AppSegmentedControl<String>(
                key: const Key('trustSafetySubTabs'),
                values: _tabs,
                labels: {
                  'reports': l10n.adminReports,
                  'abuse': l10n.adminAbuse,
                  'rules': 'Rules & Overrides',
                },
                groupValue: _sub,
                onValueChanged: (v) {
                  setState(() => _sub = v);
                  unawaited(Analytics.capture('admin_section_switched', properties: {'section': 'trust-safety', 'sub_tab': v}));
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: switch (_sub) {
            'abuse' => const AbuseTab(),
            'rules' => const _AbuseRulesSubTab(),
            _ => const ReportsTab(),
          },
        ),
      ],
    );
  }
}

class _AbuseRulesSubTab extends ConsumerStatefulWidget {
  const _AbuseRulesSubTab();

  @override
  ConsumerState<_AbuseRulesSubTab> createState() => _AbuseRulesSubTabState();
}

class _AbuseRulesSubTabState extends ConsumerState<_AbuseRulesSubTab> {
  Future<void> _refresh() async {
    ref.invalidate(_abuseSettingsProvider);
    ref.invalidate(_abuseOverridesProvider);
    await ref.read(_abuseSettingsProvider.future).then<void>((_) {}, onError: (_) {});
  }

  Future<void> _editSettings(AntiAbuseSettings current) async {
    final customDomainCap = TextEditingController(text: '${current.customDomainFreeCap}');
    final deviceCap = TextEditingController(text: '${current.deviceFreeCap}');
    final ipCap = TextEditingController(text: '${current.ip24hFreeCap}');
    final subnetCap = TextEditingController(text: '${current.subnet24hFreeCap}');
    // A server from before D-661 has no cluster auto-hold: leave those controls out.
    final hasAutoHold = current.clusterAutoHoldMode != null;
    final autoHoldMin = TextEditingController(text: '${current.clusterAutoHoldMinAccounts ?? 3}');
    var autoHoldMode = UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum.values.firstWhere(
      (e) => e.value == current.clusterAutoHoldMode?.value,
      orElse: () => UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum.enforce,
    );

    final saved = await showAdaptiveSheet<UpdateAdminAbuseSettingsRequest>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setModal) => FormSheet(
          icon: LucideIcons.shieldAlert,
          title: 'Anti-abuse rules',
          subtitle: 'Free credit caps and safe auto-hold for multi-account device clusters (#1 spared, IP-only never auto-held).',
          submitLabel: c.l10n.save,
          submitKey: const Key('saveAbuseSettings'),
          onSubmit: () {
            Navigator.pop(
              c,
              UpdateAdminAbuseSettingsRequest(
                customDomainFreeCap: int.tryParse(customDomainCap.text.trim()) ?? current.customDomainFreeCap,
                deviceFreeCap: int.tryParse(deviceCap.text.trim()) ?? current.deviceFreeCap,
                ip24hFreeCap: int.tryParse(ipCap.text.trim()) ?? current.ip24hFreeCap,
                subnet24hFreeCap: int.tryParse(subnetCap.text.trim()) ?? current.subnet24hFreeCap,
                clusterAutoHoldMode: hasAutoHold ? autoHoldMode : null,
                clusterAutoHoldMinAccounts: hasAutoHold
                    ? int.tryParse(autoHoldMin.text.trim()) ?? current.clusterAutoHoldMinAccounts
                    : null,
              ),
            );
          },
          children: [
            if (hasAutoHold) ...[
              DropdownButtonFormField<UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum>(
                key: const Key('clusterAutoHoldModeField'),
                initialValue: autoHoldMode,
                decoration: const InputDecoration(labelText: 'Cluster auto-hold mode'),
                items: [
                  for (final m in UpdateAdminAbuseSettingsRequestClusterAutoHoldModeEnum.values)
                    DropdownMenuItem(value: m, child: Text(m.value)),
                ],
                onChanged: (v) {
                  if (v != null) setModal(() => autoHoldMode = v);
                },
              ),
              TextField(
                key: const Key('clusterAutoHoldMinField'),
                controller: autoHoldMin,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Auto-hold min accounts (2-20)'),
              ),
            ],
            TextField(
              controller: customDomainCap,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Custom domain free cap'),
            ),
            TextField(
              controller: deviceCap,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Device free cap'),
            ),
            TextField(
              controller: ipCap,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'IP 24h free cap'),
            ),
            TextField(
              controller: subnetCap,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(labelText: 'Subnet 24h free cap'),
            ),
          ],
        ),
      ),
    );
    if (saved == null || !mounted) return;
    final done = await runGuarded(context, () => ref.read(backendProvider).updateAdminAbuseSettings(saved));
    if (done != null && mounted) {
      unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'abuse_settings', 'surface': 'trust_safety'}));
      showSuccess(context, context.l10n.saved);
      ref.invalidate(_abuseSettingsProvider);
    }
  }

  Future<void> _addOverride() async {
    var kind = CreateAbuseOverrideRequestKindEnum.values.first;
    final target = TextEditingController();
    final cap = TextEditingController();
    final note = TextEditingController();
    final req = await showAdaptiveSheet<CreateAbuseOverrideRequest>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setModal) => FormSheet(
          icon: LucideIcons.shieldPlus,
          title: 'Add abuse override',
          subtitle: 'Allow, cap, or block a specific domain, email, IP, or device.',
          submitLabel: c.l10n.save,
          submitKey: const Key('saveAbuseOverride'),
          onSubmit: () {
            if (target.text.trim().isEmpty) return;
            Navigator.pop(
              c,
              CreateAbuseOverrideRequest(
                kind: kind,
                target: target.text.trim(),
                cap: int.tryParse(cap.text.trim()),
                note: note.text.trim().isEmpty ? null : note.text.trim(),
              ),
            );
          },
          children: [
            DropdownButtonFormField<CreateAbuseOverrideRequestKindEnum>(
              initialValue: kind,
              decoration: const InputDecoration(labelText: 'Rule kind'),
              items: [
                for (final k in CreateAbuseOverrideRequestKindEnum.values)
                  DropdownMenuItem(value: k, child: Text(k.value)),
              ],
              onChanged: (v) {
                if (v != null) setModal(() => kind = v);
              },
            ),
            TextField(
              key: const Key('abuseOverrideValue'),
              controller: target,
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Target (domain, email, IP, or device)'),
            ),
            TextField(
              controller: cap,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Cap (optional)'),
            ),
            TextField(
              controller: note,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(labelText: 'Note (optional)'),
            ),
          ],
        ),
      ),
    );
    if (req == null || !mounted) return;
    final created = await runGuarded(context, () => ref.read(backendProvider).createAdminAbuseOverride(req));
    if (created != null && mounted) {
      unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'abuse_override', 'surface': 'trust_safety'}));
      showSuccess(context, context.l10n.saved);
      ref.invalidate(_abuseOverridesProvider);
    }
  }

  Future<void> _deleteOverride(AbuseOverride o) async {
    final ok = await adminConfirm(
      context,
      title: 'Delete override for ${o.target}?',
      confirmLabel: context.l10n.delete,
      destructive: true,
    );
    if (!ok || !mounted) return;
    await runGuarded(context, () => ref.read(backendProvider).deleteAdminAbuseOverride(o.id));
    if (mounted) ref.invalidate(_abuseOverridesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(_abuseSettingsProvider);
    final overridesAsync = ref.watch(_abuseOverridesProvider);
    return AdminSectionList(
      onRefresh: _refresh,
      children: [
        const SectionHeader(title: 'Anti-Abuse Rules'),
        AsyncView<AntiAbuseSettings>(
          value: settingsAsync,
          onRetry: () => ref.invalidate(_abuseSettingsProvider),
          loading: const Center(child: Padding(padding: EdgeInsets.all(AppSpace.lg), child: CircularProgressIndicator())),
          data: (s) => GroupedCard(
            key: const Key('adminAbuseSettingsCard'),
            children: [
              GroupedTile(
                icon: LucideIcons.mailX,
                title: 'Disposable signups & dedupe',
                subtitle: 'Disposable: ${s.disposableSignup.value} · Inbox: ${s.inboxDedupe.value} · OAuth: ${s.oauthSubDedupe.value}',
                onTap: () => _editSettings(s),
              ),
              GroupedTile(
                icon: LucideIcons.smartphone,
                title: 'Free credit caps',
                subtitle: 'Domain ${s.customDomainFreeCap} · Device ${s.deviceFreeCap} · IP 24h ${s.ip24hFreeCap} · Subnet ${s.subnet24hFreeCap}',
                onTap: () => _editSettings(s),
              ),
              if (s.clusterAutoHoldMode != null)
                GroupedTile(
                  key: const Key('adminAbuseAutoHoldTile'),
                  icon: LucideIcons.shieldCheck,
                  title: 'Auto-hold clusters',
                  subtitle: '${s.clusterAutoHoldMode!.value} · ${s.clusterAutoHoldMinAccounts ?? 3}+ accounts on same device (#1 spared)',
                  onTap: () => _editSettings(s),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Row(
          children: [
            const Expanded(child: SectionHeader(title: 'Overrides')),
            FilledButton.tonalIcon(
              key: const Key('addAbuseOverrideBtn'),
              onPressed: _addOverride,
              icon: const Icon(LucideIcons.plus, size: 16),
              label: const Text('Add override'),
            ),
          ],
        ),
        AsyncView<List<AbuseOverride>>(
          value: overridesAsync,
          onRetry: () => ref.invalidate(_abuseOverridesProvider),
          loading: const Center(child: Padding(padding: EdgeInsets.all(AppSpace.lg), child: CircularProgressIndicator())),
          data: (items) {
            if (items.isEmpty) {
              return const AdminEmptyCard(icon: LucideIcons.shieldCheck, message: 'No custom overrides yet.');
            }
            return GroupedCard(
              children: [
                for (final o in items)
                  GroupedTile(
                    icon: o.kind.value.contains('allow') ? LucideIcons.shieldCheck : LucideIcons.ban,
                    title: '${o.kind.value}: ${o.target}',
                    subtitle: [
                      if (o.cap != null) 'Cap ${o.cap}',
                      if (o.note != null && o.note!.isNotEmpty) o.note!,
                    ].join(' · '),
                    trailing: IconButton(
                      icon: const Icon(LucideIcons.trash2, size: 16),
                      onPressed: () => _deleteOverride(o),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
