import 'dart:convert';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import '../../ui/segmented.dart';
import 'ui/admin_ui.dart';

/// Decision model settings (D-454); null on a server without them, so the card stays hidden.
final adminDecisionsProvider = FutureProvider.autoDispose<DecisionSettings?>(
  (ref) => ref
      .watch(backendProvider)
      .adminDecisions()
      .then<DecisionSettings?>((s) => s, onError: (_) => null),
);

/// How each use's decisions did against what really happened, over the last [days].
final adminDecisionResultsProvider = FutureProvider.autoDispose
    .family<DecisionResults?, int>(
      (ref, days) => ref
          .watch(backendProvider)
          .adminDecisionResults(days: days)
          .then<DecisionResults?>((r) => r, onError: (_) => null),
    );

/// The decision uses in the plan's order, with their names (docs/DECISION-MODEL-PLAN.md).
const decisionUses = {
  'scan_gate': 'Scan gate',
  'reply_check': 'Reply check',
  'push_score': 'Push scoring',
  'tool_gate': 'Tool-call gate',
  'long_run': 'Long-run check',
  'effort': 'Effort picker',
  'watcher_gate': 'Watcher gate',
  'event_gate': 'Event gate',
};

const _modes = ['off', 'shadow', 'on'];
const _modeLabels = {'off': 'Off', 'shadow': 'Shadow', 'on': 'On'};

/// The settings as plain JSON, every nested object a map, for reading and changing modes.
Map<String, dynamic> _json(DecisionSettings s) =>
    jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>;

String _mode(Map<String, dynamic> json, String use) =>
    ((json['uses'] as Map?)?[use] as Map?)?['mode'] as String? ?? 'off';

/// Admin → Services → Decision models (D-454): which model answers, the shadow models compared
/// beside it, each use off, in shadow (asked and logged, never acted on) or on, and how each
/// signal did against what really happened at each threshold.
class DecisionModelsCard extends ConsumerStatefulWidget {
  const DecisionModelsCard({super.key});

  @override
  ConsumerState<DecisionModelsCard> createState() => _DecisionModelsCardState();
}

class _DecisionModelsCardState extends ConsumerState<DecisionModelsCard> {
  int _days = 14;

  Future<void> _edit(DecisionSettings current) async {
    final next = await showAdaptiveSheet<DecisionSettings>(
      context: context,
      heightFactor: 0.9,
      dialogMaxWidth: 640,
      builder: (_) => _DecisionSettingsSheet(current: current),
    );
    if (next == null || !mounted) return;
    final ok = await runGuarded(
      context,
      () => ref.read(backendProvider).setAdminDecisions(next),
    );
    if (ok == null) return;
    ref.invalidate(adminDecisionsProvider);
    if (mounted) showSuccess(context, context.l10n.saved);
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(adminDecisionsProvider).value;
    if (settings == null) return const SizedBox.shrink();
    final json = _json(settings);
    final uses = (json['uses'] as Map).keys.cast<String>().toList()
      ..sort(
        (a, b) => decisionUses.keys
            .toList()
            .indexOf(a)
            .compareTo(decisionUses.keys.toList().indexOf(b)),
      );
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final results = ref.watch(adminDecisionResultsProvider(_days));
    return Column(
      key: const Key('adminDecisions'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Decision models'),
        AppCard(
          onTap: () => _edit(settings),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.split, size: 18),
                  const SizedBox(width: AppSpace.xs),
                  Expanded(
                    child: Text(
                      settings.model.isEmpty
                          ? 'No model chosen: nothing acts'
                          : settings.model,
                      key: const Key('adminDecisionsModel'),
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(
                    LucideIcons.pencil,
                    size: 16,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.xxs),
              Text(
                [
                  if (settings.shadowModels.isNotEmpty)
                    'Shadow: ${settings.shadowModels.join(', ')}'
                  else
                    'No shadow models',
                  'times out after ${settings.timeoutMs} ms',
                ].join(' · '),
                style: muted,
              ),
              const SizedBox(height: AppSpace.sm),
              Wrap(
                spacing: AppSpace.xs,
                runSpacing: AppSpace.xs,
                children: [
                  for (final u in uses)
                    AdminStatusPill(
                      '${decisionUses[u] ?? u}: ${_modeLabels[_mode(json, u)] ?? _mode(json, u)}',
                      key: Key('adminDecisionUse-$u'),
                      tone: switch (_mode(json, u)) {
                        'on' => AdminTone.positive,
                        'shadow' => AdminTone.info,
                        _ => AdminTone.neutral,
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        AdminFilterChips<int>(
          key: const Key('adminDecisionDays'),
          values: const [7, 14, 30, 90],
          labels: const {
            7: '7 days',
            14: '14 days',
            30: '30 days',
            90: '90 days',
          },
          selected: _days,
          onSelected: (d) => setState(() => _days = d),
        ),
        const SizedBox(height: AppSpace.sm),
        switch (results) {
          AsyncData(value: final r?) when r.items.isNotEmpty => Column(
            key: const Key('adminDecisionResults'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (final item in r.items) _SignalCard(item: item)],
          ),
          AsyncLoading() => const Padding(
            padding: EdgeInsets.all(AppSpace.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
          _ => const AdminEmptyCard(
            key: Key('adminDecisionResultsEmpty'),
            icon: LucideIcons.chartNoAxesColumn,
            message: 'No decisions logged in this window. Put a use in shadow to start comparing.',
          ),
        },
        const SizedBox(height: AppSpace.lg),
      ],
    );
  }
}

/// One signal of one model: how often it answered, how fast, what it cost, and at each threshold
/// how many times the code would act and how many of those were right.
class _SignalCard extends StatelessWidget {
  const _SignalCard({required this.item});
  final DecisionSignalResult item;

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontFeatures: AppText.tabular,
    );
    final answeredShare = item.rows == 0
        ? 0
        : (item.answered * 100 / item.rows).round();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.sm),
      child: AppCard(
        key: Key('adminDecisionSignal-${item.signal}-${item.model}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${decisionUses[item.use] ?? item.use} · ${item.signal}',
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Flexible(
                  child: Text(
                    item.model,
                    overflow: TextOverflow.ellipsis,
                    style: muted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.xxs),
            Text(
              [
                '${item.rows} asked',
                '$answeredShare% answered',
                if (item.errors > 0) '${item.errors} errors',
                'p50 ${item.latencyP50Ms.round()} ms · p95 ${item.latencyP95Ms.round()} ms',
                '\$${item.costUsd.toStringAsFixed(item.costUsd < 1 ? 4 : 2)}',
              ].join(' · '),
              style: muted,
            ),
            Text(
              '${item.labelled} with an outcome, ${item.positives} where it happened',
              style: muted,
            ),
            if (item.thresholds.isNotEmpty) ...[
              const SizedBox(height: AppSpace.xs),
              for (final t in item.thresholds)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 56,
                        child: Text('at ${t.threshold}', style: muted),
                      ),
                      Expanded(
                        child: Text(
                          [
                            'acts on ${t.acted}',
                            if (t.acted > 0)
                              '${(t.actedPositive * 100 / t.acted).round()}% right',
                            '${t.actedPositive} right · ${t.actedNegative} wrong',
                            if (t.actedSevere > 0) '${t.actedSevere} severe',
                          ].join(' · '),
                          style: muted?.copyWith(
                            color: t.actedSevere > 0
                                ? context.appColors.negative
                                : null,
                          ),
                        ),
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

/// Edits the decision model, the shadow models, the timeout and each use's mode. Thresholds keep
/// their saved values.
class _DecisionSettingsSheet extends StatefulWidget {
  const _DecisionSettingsSheet({required this.current});
  final DecisionSettings current;

  @override
  State<_DecisionSettingsSheet> createState() => _DecisionSettingsSheetState();
}

class _DecisionSettingsSheetState extends State<_DecisionSettingsSheet> {
  late final _json = _jsonOf();
  late final _model = TextEditingController(text: widget.current.model);
  late final _shadow = TextEditingController(
    text: widget.current.shadowModels.join(', '),
  );
  late final _timeout = TextEditingController(
    text: '${widget.current.timeoutMs}',
  );
  String? _timeoutError;

  Map<String, dynamic> _jsonOf() =>
      jsonDecode(jsonEncode(widget.current.toJson())) as Map<String, dynamic>;

  @override
  void dispose() {
    _model.dispose();
    _shadow.dispose();
    _timeout.dispose();
    super.dispose();
  }

  void _submit() {
    final timeout = int.tryParse(_timeout.text.trim());
    if (timeout == null || timeout < 200 || timeout > 5000) {
      setState(() => _timeoutError = 'Between 200 and 5000 ms');
      return;
    }
    final shadow = _shadow.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .take(5)
        .toList();
    final next = {
      ..._json,
      'model': _model.text.trim(),
      'shadow_models': shadow,
      'timeout_ms': timeout,
    };
    Navigator.pop(context, DecisionSettings.fromJson(next));
  }

  @override
  Widget build(BuildContext context) {
    final uses = (_json['uses'] as Map<String, dynamic>);
    final ordered = uses.keys.toList()
      ..sort(
        (a, b) => decisionUses.keys
            .toList()
            .indexOf(a)
            .compareTo(decisionUses.keys.toList().indexOf(b)),
      );
    return FormSheet(
      icon: LucideIcons.split,
      title: 'Decision models',
      subtitle: 'Shadow asks every shadow model and logs the answers without acting on them. On asks the decision model and acts on its answer. No answer always keeps today\'s behaviour.',
      submitLabel: context.l10n.save,
      submitKey: const Key('saveDecisions'),
      onSubmit: _submit,
      children: [
        TextField(
          key: const Key('decisionModel'),
          controller: _model,
          autocorrect: false,
          decoration: const InputDecoration(
            labelText: 'Decision model',
            helperText: 'OpenRouter id, pinned (typesafe/jev-1.14). Empty: nothing acts.',
          ),
        ),
        TextField(
          key: const Key('decisionShadowModels'),
          controller: _shadow,
          autocorrect: false,
          decoration: const InputDecoration(
            labelText: 'Shadow models',
            helperText: 'Up to 5, separated by commas',
          ),
        ),
        TextField(
          key: const Key('decisionTimeout'),
          controller: _timeout,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Timeout (ms)',
            errorText: _timeoutError,
          ),
        ),
        for (final u in ordered) ...[
          Text(
            decisionUses[u] ?? u,
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          AppSegmentedControl<String>(
            key: Key('decisionMode-$u'),
            values: _modes,
            labels: _modeLabels,
            groupValue: _mode(_json, u),
            onValueChanged: (v) =>
                setState(() => (uses[u] as Map<String, dynamic>)['mode'] = v),
          ),
        ],
      ],
    );
  }
}
