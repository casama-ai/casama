import 'dart:convert';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/backend.dart' show CostQuery;
import '../../../core/haptics.dart';
import '../../../core/providers.dart';
import '../../../core/share.dart';
import '../../../core/widgets.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/adaptive_modal.dart';
import '../../../ui/form_sheet.dart';
import '../../../ui/segmented.dart';
import 'cost_currency.dart';
import 'cost_format.dart';
import 'cost_view.dart';

String costPeriodLabel(AppLocalizations l10n, CostPeriod p) =>
    p == CostPeriod.custom
    ? l10n.costPeriodCustom
    : l10n.costPeriodDays(p.days);

String _ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Opens the calendar and narrows the view to the picked days. They are UTC days: the calendar's
/// dates are sent as they read, with no shift to the device's time zone. A year at most.
Future<void> pickCostRange(BuildContext context, WidgetRef ref) async {
  final view = ref.read(costViewProvider);
  final now = DateTime.now().toUtc();
  final today = DateTime(now.year, now.month, now.day);
  DateTime? local(String? day) {
    final d = day == null ? null : costDay(day);
    return d == null ? null : DateTime(d.year, d.month, d.day);
  }

  final from = local(view.from);
  final to = local(view.to);
  final picked = await showDateRangePicker(
    context: context,
    firstDate: DateTime(today.year - 3, today.month, today.day),
    lastDate: today,
    initialDateRange: from != null && to != null && !to.isAfter(today)
        ? DateTimeRange(start: from, end: to)
        : DateTimeRange(
            start: DateUtils.addDaysToDate(today, -(view.query.days - 1)),
            end: today,
          ),
  );
  if (picked == null) return;
  final end = DateUtils.dateOnly(picked.end);
  var start = DateUtils.dateOnly(picked.start);
  final earliest = DateUtils.addDaysToDate(end, -365);
  if (start.isBefore(earliest)) start = earliest;
  ref.read(costViewProvider.notifier).setRange(_ymd(start), _ymd(end));
}

/// 7 days, 30 days, 90 days or a range from the calendar.
class CostPeriodControl extends ConsumerWidget {
  const CostPeriodControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final period = ref.watch(costViewProvider.select((v) => v.period));
    return Semantics(
      container: true,
      label: l10n.costPeriod,
      child: AppSegmentedControl<CostPeriod>(
        key: const Key('costPeriod'),
        values: CostPeriod.values,
        labels: {
          for (final p in CostPeriod.values) p: costPeriodLabel(l10n, p),
        },
        groupValue: period,
        onValueChanged: (p) => p == CostPeriod.custom
            ? pickCostRange(context, ref)
            : ref.read(costViewProvider.notifier).setPeriod(p),
      ),
    );
  }
}

/// Service, Key, Apps & MCP, Feature, Model, Workspace: one sliding control on a wide window,
/// chips that wrap onto a second line on a phone (nothing scrolls sideways).
class CostGroupControl extends ConsumerWidget {
  const CostGroupControl({super.key, required this.wide});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final group = ref.watch(costViewProvider.select((v) => v.group));
    void pick(CostGroup g) => ref.read(costViewProvider.notifier).setGroup(g);
    if (wide) {
      return Semantics(
        container: true,
        label: l10n.costGroupBy,
        child: AppSegmentedControl<CostGroup>(
          key: const Key('costGroup'),
          values: CostGroup.values,
          labels: {
            for (final g in CostGroup.values) g: costGroupLabel(l10n, g),
          },
          groupValue: group,
          onValueChanged: pick,
        ),
      );
    }
    return Semantics(
      container: true,
      label: l10n.costGroupBy,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.gutter),
        child: Wrap(
          key: const Key('costGroupChips'),
          spacing: AppSpace.xs,
          runSpacing: AppSpace.xs,
          children: [
            for (final g in CostGroup.values)
              ChoiceChip(
                key: Key('costGroup-${g.value}'),
                avatar: Icon(
                  costGroupIcon(g),
                  size: 16,
                  color: g == group
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurfaceVariant,
                ),
                label: Text(costGroupLabel(l10n, g)),
                selected: g == group,
                showCheckmark: false,
                onSelected: (_) {
                  HapticsHelper.selection();
                  pick(g);
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// What the view is narrowed to, one chip each, with a button that removes it.
class CostFilterChips extends ConsumerWidget {
  const CostFilterChips({super.key, this.emptyHint = true});

  /// Says how to add a filter when there is none (the wide layout has room for it).
  final bool emptyHint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final filters = ref.watch(costViewProvider.select((v) => v.filters));
    if (filters.isEmpty) {
      return emptyHint
          ? Text(
              l10n.costNoFilters,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            )
          : const SizedBox.shrink();
    }
    return Wrap(
      spacing: AppSpace.xs,
      runSpacing: AppSpace.xxs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final e in filters.entries)
          InputChip(
            key: Key('costFilter-${e.key.value}'),
            avatar: Icon(costGroupIcon(e.key), size: 16),
            label: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: Text(
                l10n.costFilterChip(
                  costGroupLabel(l10n, e.key),
                  costRowLabel(l10n, e.value.id, e.value.label),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            visualDensity: VisualDensity.compact,
            deleteIcon: const Icon(LucideIcons.x, size: 16),
            deleteButtonTooltipMessage: l10n.costRemoveFilter(
              costRowLabel(l10n, e.value.id, e.value.label),
            ),
            onDeleted: () =>
                ref.read(costViewProvider.notifier).removeFilter(e.key),
          ),
      ],
    );
  }
}

/// Tests take the file here instead of the platform's share sheet.
@visibleForTesting
Future<void> Function(String name, String csv)? debugCostShare;

/// Fetches the view as CSV and hands it to the share sheet (Save to Files, AirDrop, a mail).
class CostExportButton extends ConsumerStatefulWidget {
  const CostExportButton({
    super.key,
    required this.query,
    this.from,
    this.to,
    this.expand = false,
  });
  final CostQuery query;

  /// The period's days as the server gave them, for the file's name.
  final String? from;
  final String? to;
  final bool expand;

  @override
  ConsumerState<CostExportButton> createState() => _CostExportButtonState();
}

class _CostExportButtonState extends ConsumerState<CostExportButton> {
  var _busy = false;

  Future<void> _export() async {
    setState(() => _busy = true);
    final origin = shareOrigin(context);
    final csv = await runGuarded(
      context,
      () => ref.read(backendProvider).adminCostsCsv(widget.query),
    );
    if (mounted) setState(() => _busy = false);
    if (csv == null) return;
    final days = widget.from != null && widget.to != null
        ? '${widget.from}_${widget.to}'
        : '${widget.query.days}d';
    final name =
        'casama-costs-${widget.query.group.value}-$days${widget.query.filters.isEmpty ? '' : '-filtered'}.csv';
    if (debugCostShare case final share?) return share(name, csv);
    await shareFiles(
      [XFile.fromData(utf8.encode(csv), name: name, mimeType: 'text/csv')],
      names: [name],
      origin: origin,
    );
  }

  @override
  Widget build(BuildContext context) {
    final button = OutlinedButton.icon(
      key: const Key('costExport'),
      onPressed: _busy ? null : _export,
      icon: _busy
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(LucideIcons.sheet, size: 18),
      label: Text(context.l10n.exportCsv),
    );
    return widget.expand
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}

/// Consumables vs Fixed costs: keeps real metered consumption apart from recurring subscriptions.
class CostSectionControl extends ConsumerWidget {
  const CostSectionControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Semantics(
      label: l10n.costSectionLabel,
      container: true,
      child: AppSegmentedControl<CostSection>(
        key: const Key('costSection'),
        values: CostSection.values,
        labels: {
          CostSection.consumables: l10n.costTabConsumables,
          CostSection.fixed: l10n.costTabFixed,
        },
        groupValue: ref.watch(costSectionProvider),
        onValueChanged: (s) {
          HapticsHelper.selection();
          ref.read(costSectionProvider.notifier).set(s);
        },
      ),
    );
  }
}

/// USD vs PHP currency toggle (live USD → PHP rate).
class CostCurrencyControl extends ConsumerWidget {
  const CostCurrencyControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Semantics(
      label: l10n.costCurrencyLabel,
      container: true,
      child: AppSegmentedControl<CostCurrency>(
        key: const Key('costCurrency'),
        values: CostCurrency.values,
        labels: {
          CostCurrency.usd: l10n.costCurrencyUsd,
          CostCurrency.php: l10n.costCurrencyPhp,
        },
        groupValue: ref.watch(costCurrencyProvider),
        onValueChanged: (c) {
          HapticsHelper.selection();
          ref.read(costCurrencyProvider.notifier).set(c);
        },
      ),
    );
  }
}

/// Footnote showing the active USD → PHP conversion rate whenever PHP is selected.
class CostFxRateNote extends ConsumerWidget {
  const CostFxRateNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final money = ref.watch(costMoneyProvider);
    if (!money.isPhp) return const SizedBox.shrink();
    final l10n = context.l10n;
    final rate = money.phpPerUsd.toStringAsFixed(2);
    final date = money.rateDate;
    final text = date != null
        ? l10n.costFxRateNote(rate, date)
        : l10n.costFxRateFallback(rate);
    return FormNote(
      text,
      key: const Key('costFxRateNote'),
      icon: LucideIcons.arrowLeftRight,
    );
  }
}

/// Paid or Estimated (REAL-COSTS-PLAN): what actually leaves the account, or the same usage at
/// list prices. Flipping it never asks the server again.
class CostBasisControl extends ConsumerWidget {
  const CostBasisControl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Semantics(
      label: l10n.costModeLabel,
      container: true,
      child: AppSegmentedControl<CostBasis>(
        key: const Key('costBasis'),
        values: CostBasis.values,
        labels: {
          CostBasis.paid: l10n.costModePaid,
          CostBasis.estimated: l10n.costModeEstimated,
        },
        groupValue: ref.watch(costBasisProvider),
        onValueChanged: (b) {
          HapticsHelper.selection();
          ref.read(costBasisProvider.notifier).set(b);
        },
      ),
    );
  }
}

/// The phone's one button for the period and the filters, and the sheet behind it.
class CostOptionsButton extends ConsumerWidget {
  const CostOptionsButton({super.key, this.from, this.to});
  final String? from;
  final String? to;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final count = ref.watch(
      costViewProvider.select((v) => v.filters.length),
    );
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: FilledButton.tonalIcon(
        key: const Key('costOptions'),
        onPressed: () => showAdaptiveSheet<void>(
          context: context,
          builder: (_) => _CostOptionsSheet(from: from, to: to),
        ),
        icon: const Icon(LucideIcons.slidersHorizontal, size: 18),
        label: Text(l10n.costOptions),
      ),
    );
  }
}

class _CostOptionsSheet extends ConsumerWidget {
  const _CostOptionsSheet({this.from, this.to});
  final String? from;
  final String? to;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final view = ref.watch(costViewProvider);
    final label = context.textTheme.labelLarge?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    return FormSheet(
      icon: LucideIcons.slidersHorizontal,
      title: l10n.costOptions,
      submitLabel: l10n.costDone,
      submitKey: const Key('costOptionsDone'),
      showCancel: false,
      onSubmit: () => Navigator.pop(context),
      children: [
        Text(l10n.costCurrencyLabel, style: label),
        const CostCurrencyControl(),
        Text(l10n.costPeriod, style: label),
        const CostPeriodControl(),
        if (view.period == CostPeriod.custom &&
            view.from != null &&
            view.to != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('costPickRange'),
              onPressed: () => pickCostRange(context, ref),
              icon: const Icon(LucideIcons.calendarRange, size: 18),
              label: Text(costRange(context, view.from!, view.to!)),
            ),
          ),
        FormNote(l10n.costDaysUtc, icon: LucideIcons.globe),
        Text(l10n.costSort, style: label),
        AppSegmentedControl<CostColumn>(
          key: const Key('costSort'),
          values: const [
            CostColumn.spent,
            CostColumn.change,
            CostColumn.calls,
            CostColumn.name,
          ],
          labels: {
            CostColumn.spent: costSpendLabel(l10n, ref.watch(costBasisProvider)),
            CostColumn.change: l10n.costColChange,
            CostColumn.calls: l10n.costColCalls,
            CostColumn.name: l10n.costSortName,
          },
          groupValue: view.sort,
          onValueChanged: ref.read(costViewProvider.notifier).setSort,
        ),
        Text(l10n.costFilters, style: label),
        const CostFilterChips(),
        CostExportButton(query: view.query, from: from, to: to, expand: true),
      ],
    );
  }
}
