import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend.dart';
import '../../core/date_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/form_sheet.dart';
import '../../ui/property_row.dart';
import '../computer/bot_places.dart';
import '../timeline/timeline_screen.dart' show runStatusStyle;
import 'cron_words.dart';

/// A routine's latest runs, newest first (Improve app 1).
final routineRunsProvider = FutureProvider.autoDispose
    .family<List<RunSummary>, String>(
      (ref, routineId) => ref.watch(backendProvider).routineRuns(routineId),
    );

/// Recent event deliveries for an event-triggered routine (EVENT-TRIGGERS-PLAN §7.2).
final routineDeliveriesProvider = FutureProvider.autoDispose
    .family<List<RoutineDelivery>, String>(
      (ref, routineId) => ref.watch(backendProvider).routineDeliveries(routineId),
    );

/// Edit a routine: its name, instructions and when it runs, with its recent runs below
/// (Improve app 1). Event routines (webhook, calendar, message, device) keep their trigger; only
/// a repeating routine's schedule and a one-time routine's time can change here.
class EditRoutineSheet extends ConsumerStatefulWidget {
  const EditRoutineSheet({super.key, required this.routine});
  final Routine routine;

  @override
  ConsumerState<EditRoutineSheet> createState() => _EditRoutineSheetState();
}

class _EditRoutineSheetState extends ConsumerState<EditRoutineSheet> {
  late final _name = TextEditingController(text: widget.routine.name);
  late final _instructions = TextEditingController(
    text: widget.routine.instructionsMd,
  );
  late final _cron = TextEditingController(
    text: widget.routine.scheduleCron ?? '',
  );
  late final _timezone = TextEditingController(text: widget.routine.timezone);
  late DateTime _runAt =
      (widget.routine.nextRunAt ?? DateTime.now().add(const Duration(hours: 1)))
          .toLocal();
  var _runAtChanged = false;
  var _busy = false;

  /// Where its computer work happens (computer places): the bot's own computer, or the person's.
  late var _computer = widget.routine.computer?.value ?? 'bot_computer';

  /// Whether its runs may use a computer at all (D-627).
  late var _usesComputer = widget.routine.usesComputer ?? true;

  /// Event routine guardrails (EVENT-TRIGGERS-PLAN §7.2).
  late final _conditionMd = TextEditingController(text: widget.routine.conditionMd ?? '');
  late var _cooldownSeconds = widget.routine.cooldownSeconds ?? 0;
  var _testing = false;
  var _secretBusy = false;

  bool get _schedule => widget.routine.trigger == RoutineTrigger.schedule;
  bool get _once => widget.routine.trigger == RoutineTrigger.once;
  bool get _isEvent => !_schedule && !_once;
  bool get _isWebhook =>
      widget.routine.trigger == RoutineTrigger.webhook ||
      widget.routine.trigger == RoutineTrigger.github;

  @override
  void dispose() {
    _name.dispose();
    _instructions.dispose();
    _cron.dispose();
    _timezone.dispose();
    _conditionMd.dispose();
    super.dispose();
  }

  static bool _cronLooksValid(String cron) =>
      cron.trim().split(RegExp(r'\s+')).length == 5;

  Future<void> _pickTime() async {
    unfocusBeforeModal();
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _runAt.isBefore(now) ? now : _runAt,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_runAt),
    );
    if (time == null) return;
    setState(() {
      _runAt = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      _runAtChanged = true;
    });
  }

  Future<void> _save() async {
    final r = widget.routine;
    String? changed(String now, String before) =>
        now.trim() == before.trim() ? null : now.trim();
    final name = changed(_name.text, r.name);
    final instructions = changed(_instructions.text, r.instructionsMd);
    final cron = _schedule ? changed(_cron.text, r.scheduleCron ?? '') : null;
    final timezone = _schedule ? changed(_timezone.text, r.timezone) : null;
    final runAt = _once && _runAtChanged ? _runAt : null;
    final computer = _computer == (r.computer?.value ?? 'bot_computer') ? null : _computer;
    final usesComputer = _usesComputer == (r.usesComputer ?? true) ? null : _usesComputer;
    final conditionMd = _isEvent ? changed(_conditionMd.text, r.conditionMd ?? '') : null;
    final cooldownSeconds = _isEvent && _cooldownSeconds != (r.cooldownSeconds ?? 0) ? _cooldownSeconds : null;
    if (name == null &&
        instructions == null &&
        cron == null &&
        timezone == null &&
        runAt == null &&
        computer == null &&
        usesComputer == null &&
        conditionMd == null &&
        cooldownSeconds == null) {
      Navigator.of(context).pop(false);
      return;
    }
    setState(() => _busy = true);
    final ok = await runGuarded(context, () async {
      await ref
          .read(backendProvider)
          .updateRoutine(
            r.id,
            name: name,
            instructions: instructions,
            scheduleCron: cron,
            timezone: timezone,
            runAt: runAt,
            computer: computer,
            usesComputer: usesComputer,
            conditionMd: conditionMd,
            cooldownSeconds: cooldownSeconds,
          );
      return true;
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok == true) {
      showSuccess(context, context.l10n.routineSaved);
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final valid =
        _name.text.trim().isNotEmpty &&
        _instructions.text.trim().isNotEmpty &&
        (!_schedule ||
            (_cronLooksValid(_cron.text) &&
                _timezone.text.trim().isNotEmpty)) &&
        (!_once || !_runAtChanged || _runAt.isAfter(DateTime.now()));
    final runs = ref.watch(routineRunsProvider(widget.routine.id));
    // "Where it works" is a choice when one of this person's computers lets the bot in, or the
    // routine is already set to theirs. A routine runs for the person who made it, and the server
    // lets only them point it at their own computer.
    final places = ref.watch(botPlacesProvider(widget.routine.botId)).value;
    final canPickPlace = places != null && places.home != null && (places.myComputer != null || _computer == 'my_computer');
    return FormSheet(
      icon: LucideIcons.pencil,
      title: l10n.routineEditTitle,
      subtitle: l10n.routineEditSubtitle,
      submitLabel: l10n.save,
      submitKey: const Key('saveRoutine'),
      busy: _busy,
      onSubmit: valid && !_busy ? _save : null,
      children: [
        TextField(
          key: const Key('editRoutineName'),
          controller: _name,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: l10n.routineName),
          onChanged: (_) => setState(() {}),
        ),
        TextField(
          key: const Key('editRoutineInstructions'),
          controller: _instructions,
          minLines: 3,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            labelText: l10n.routineInstructions,
            hintText: l10n.routineInstructionsHint,
            alignLabelWithHint: true,
          ),
          onChanged: (_) => setState(() {}),
        ),
        if (_schedule) ...[
          TextField(
            key: const Key('editRoutineCron'),
            controller: _cron,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.cronExpression,
              helperText: _cronLooksValid(_cron.text)
                  ? scheduleWords(context, _cron.text.trim())
                  : l10n.cronHelp,
            ),
            onChanged: (_) => setState(() {}),
          ),
          TextField(
            key: const Key('editRoutineTimezone'),
            controller: _timezone,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(labelText: l10n.timezone),
            onChanged: (_) => setState(() {}),
          ),
        ],
        if (_once)
          ListTile(
            key: const Key('editRoutineRunAt'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(LucideIcons.calendarClock),
            title: Text(l10n.routineRunsAt),
            trailing: Text(
              '${_runAt.formattedWeekdayDate(context)} · ${_runAt.formattedTime(context)}',
              style: context.textTheme.bodyLarge?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: _pickTime,
          ),
        if (_isEvent) ...[
          if (widget.routine.trigger == RoutineTrigger.appEvent && widget.routine.triggerStatus != null)
            Row(
              children: [
                StatusLabel(
                  key: const Key('editTriggerHealth'),
                  text: switch (widget.routine.triggerStatus!) {
                    RoutineTriggerStatusEnum.active => l10n.routineTriggerListening,
                    RoutineTriggerStatusEnum.pending => l10n.routineTriggerSettingUp,
                    RoutineTriggerStatusEnum.error => l10n.statusNeedsAttention,
                    RoutineTriggerStatusEnum.removing => l10n.routineTriggerRemoving,
                  },
                  color: switch (widget.routine.triggerStatus!) {
                    RoutineTriggerStatusEnum.active => scheme.primary,
                    RoutineTriggerStatusEnum.pending => context.appColors.warning,
                    RoutineTriggerStatusEnum.error => scheme.error,
                    RoutineTriggerStatusEnum.removing => scheme.onSurfaceVariant,
                  },
                  pill: true,
                  icon: LucideIcons.zap,
                ),
                if (widget.routine.triggerError != null) ...[
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Text(
                      widget.routine.triggerError!,
                      style: context.textTheme.bodySmall?.copyWith(color: scheme.error),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          TextField(
            key: const Key('editRoutineCondition'),
            controller: _conditionMd,
            minLines: 1,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.newline,
            decoration: InputDecoration(
              labelText: l10n.routineConditionLabel,
              hintText: l10n.routineConditionHintVip,
            ),
            onChanged: (_) => setState(() {}),
          ),
          GroupedCard(
            children: [
              PropertyRow<int>(
                key: const Key('editRoutineCooldown'),
                icon: LucideIcons.timer,
                title: l10n.routineCooldown,
                value: switch (_cooldownSeconds) {
                  <= 0 => 'No cooldown',
                  60 => '1 min',
                  300 => '5 min',
                  900 => '15 min',
                  3600 => '1 hour',
                  final s when s % 3600 == 0 => '${s ~/ 3600} hr',
                  final s when s % 60 == 0 => '${s ~/ 60} min',
                  final s => '${s}s',
                },
                options: [
                  for (final o in const [(0, 'No cooldown'), (60, '1 min'), (300, '5 min'), (900, '15 min'), (3600, '1 hour')])
                    PropertyOption(value: o.$1, label: o.$2, selected: o.$1 == _cooldownSeconds),
                ],
                onSelected: (v) => setState(() => _cooldownSeconds = v),
              ),
            ],
          ),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              OutlinedButton.icon(
                key: const Key('testTriggerButton'),
                icon: const Icon(LucideIcons.flaskConical, size: 16),
                label: Text(_testing ? l10n.routineTestTesting : l10n.routineTestTrigger),
                onPressed: _testing
                    ? null
                    : () async {
                        setState(() => _testing = true);
                        final res = await runGuarded(
                          context,
                          () => ref.read(backendProvider).testRoutineTrigger(widget.routine.id, dryRun: true),
                        );
                        if (!context.mounted) return;
                        setState(() => _testing = false);
                        ref.invalidate(routineDeliveriesProvider(widget.routine.id));
                        if (res != null) {
                          showMessage(
                            context,
                            res.wouldFire
                                ? l10n.routineTestMatched
                                : l10n.routineTestSkipped(res.reason ?? res.status.value),
                          );
                        }
                      },
              ),
              if (_isWebhook) ...[
                OutlinedButton.icon(
                  key: const Key('claimWebhookSecretButton'),
                  icon: const Icon(LucideIcons.eye, size: 16),
                  label: Text(l10n.routineRevealSecret),
                  onPressed: _busy || _secretBusy
                      ? null
                      : () async {
                          setState(() => _secretBusy = true);
                          try {
                            final claimed = await runGuarded(
                              context,
                              () => ref.read(backendProvider).claimRoutineWebhookSecret(widget.routine.id),
                            );
                            if (!context.mounted || claimed == null) return;
                            await Clipboard.setData(ClipboardData(text: claimed.webhookSecret));
                            if (!context.mounted) return;
                            showSuccess(context, l10n.routineSecretCopiedOnce);
                          } finally {
                            if (mounted) setState(() => _secretBusy = false);
                          }
                        },
                ),
                OutlinedButton.icon(
                  key: const Key('rotateWebhookSecretButton'),
                  icon: const Icon(LucideIcons.keyRound, size: 16),
                  label: Text(l10n.routineRotateSecret),
                  onPressed: _busy || _secretBusy
                      ? null
                      : () async {
                          setState(() => _secretBusy = true);
                          try {
                            final rotated = await runGuarded(
                              context,
                              () => ref.read(backendProvider).rotateRoutineWebhookSecret(widget.routine.id),
                            );
                            if (!context.mounted || rotated == null) return;
                            await Clipboard.setData(ClipboardData(text: rotated.webhookSecret));
                            if (!context.mounted) return;
                            showSuccess(context, l10n.routineSecretRotated);
                          } finally {
                            if (mounted) setState(() => _secretBusy = false);
                          }
                        },
                ),
              ],
            ],
          ),
          Text(
            l10n.routineRecentEvents,
            style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          ref.watch(routineDeliveriesProvider(widget.routine.id)).when(
            loading: () => const SkeletonText(widthFactor: 0.6),
            error: (_, _) => Text(l10n.somethingWentWrong, style: TextStyle(color: scheme.error)),
            data: (deliveries) => deliveries.isEmpty
                ? Text(
                    l10n.routineNoEvents,
                    key: const Key('routineNoDeliveries'),
                    style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                  )
                : Column(
                    key: const Key('routineDeliveries'),
                    children: [
                      for (final d in deliveries.take(10))
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              StatusLabel(
                                text: d.status.value.replaceAll('_', ' '),
                                color: switch (d.status) {
                                  RoutineDeliveryStatus.started || RoutineDeliveryStatus.dryRunMatch => scheme.primary,
                                  RoutineDeliveryStatus.badSignature || RoutineDeliveryStatus.loopPaused || RoutineDeliveryStatus.error => scheme.error,
                                  _ => scheme.onSurfaceVariant,
                                },
                                pill: true,
                              ),
                              const SizedBox(width: AppSpace.sm),
                              Expanded(
                                child: Text(
                                  d.eventName ?? d.reason ?? d.triggerType,
                                  style: context.textTheme.bodySmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              TimeAgo(
                                d.createdAt,
                                style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ],
        SwitchListTile(
          key: const Key('editRoutineUsesComputer'),
          contentPadding: EdgeInsets.zero,
          secondary: Icon(_usesComputer ? LucideIcons.monitor : LucideIcons.monitorOff),
          title: Text(l10n.routineUsesComputer),
          subtitle: Text(_usesComputer ? l10n.routineUsesComputerOn : l10n.routineUsesComputerOff),
          value: _usesComputer,
          onChanged: _busy ? null : (v) => setState(() => _usesComputer = v),
        ),
        if (canPickPlace && _usesComputer)
          ListTile(
            key: const Key('editRoutineWhere'),
            contentPadding: EdgeInsets.zero,
            leading: Icon(_computer == 'my_computer' ? LucideIcons.laptop : LucideIcons.monitor),
            title: Text(l10n.routineWhere),
            subtitle: Text(_computer == 'my_computer' ? l10n.routineWhereMine : l10n.routineWhereBot),
            trailing: Icon(LucideIcons.chevronsUpDown, color: scheme.onSurfaceVariant),
            onTap: () async {
              unfocusBeforeModal();
              final picked = await showChoiceSheet<String>(
                context,
                title: l10n.routineWhere,
                subtitle: l10n.routineWhereHelp,
                icon: LucideIcons.mapPin,
                selected: _computer,
                choices: [
                  Choice(key: const Key('routineWhere-bot'), value: 'bot_computer', label: l10n.routineWhereBot, subtitle: l10n.routineWhereBotHelp, icon: LucideIcons.monitor),
                  Choice(key: const Key('routineWhere-mine'), value: 'my_computer', label: l10n.routineWhereMine, subtitle: l10n.routineWhereMineHelp, icon: LucideIcons.laptop),
                ],
              );
              if (picked != null && mounted) setState(() => _computer = picked.value);
            },
          ),
        Text(
          l10n.routineRecentRuns,
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        runs.when(
          loading: () => const SkeletonText(widthFactor: 0.6),
          error: (_, _) => Text(
            l10n.somethingWentWrong,
            style: TextStyle(color: scheme.error),
          ),
          data: (list) => list.isEmpty
              ? Text(
                  l10n.routineNoRuns,
                  key: const Key('routineNoRuns'),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                )
              : Column(
                  key: const Key('routineRuns'),
                  children: [
                    for (final run in list)
                      _RunRow(run: run, botId: widget.routine.botId),
                  ],
                ),
        ),
      ],
    );
  }
}

class _RunRow extends StatelessWidget {
  const _RunRow({required this.run, required this.botId});
  final RunSummary run;
  final String botId;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final (label, color, icon) = runStatusStyle(context, run.status);
    return InkWell(
      key: Key('routineRun-${run.id}'),
      borderRadius: BorderRadius.circular(AppRadius.icon),
      onTap: () {
        final router = GoRouter.maybeOf(context);
        Navigator.of(context).pop();
        router?.pushOnce('/bots/$botId/runs/${run.id}');
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
        child: Row(
          children: [
            StatusLabel(text: label, color: color, pill: true, icon: icon),
            const SizedBox(width: AppSpace.sm),
            Expanded(
              child: TimeAgo(
                run.createdAt,
                style: context.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            Text(
              formatUsd(run.costUsd, context.l10n.localeName),
              style: context.textTheme.labelMedium?.copyWith(
                fontFeatures: AppText.tabular,
                color: scheme.onSurfaceVariant,
              ),
            ),
            Icon(
              LucideIcons.chevronRightDir,
              size: 16,
              color: scheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
