import 'dart:async';
import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/date_format.dart';
import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import 'admin_nav.dart';
import 'admin_search.dart';
import 'ui/admin_ui.dart';

typedef _MailQuery = ({String query, String filter, int limit});

/// One page of addresses (search, filter and paging run on the server), with counts over every
/// match, the last 24 hours against the day's ceiling (BOT-EMAIL-NEXT-PLAN §4) and daily volume.
final _adminMailProvider = FutureProvider.autoDispose.family<AdminMailAddresses200Response, _MailQuery>(
  (r, q) => r.watch(backendProvider).adminMailPage(query: q.query, filter: q.filter, limit: q.limit),
);

final _adminMailReservedProvider = FutureProvider.autoDispose<List<String>>(
  (r) => r.watch(backendProvider).adminMailReservedNames(),
);

/// Admin console > Mail (BOT-EMAIL-PLAN Phase 3): today's sending against the daily ceiling, every
/// hosted address with its recent sending health, pause/lift (lifting clears an automatic pause),
/// and the instance's reserved names.
class AdminMailTab extends ConsumerStatefulWidget {
  const AdminMailTab({super.key});

  @override
  ConsumerState<AdminMailTab> createState() => _AdminMailTabState();
}

class _AdminMailTabState extends ConsumerState<AdminMailTab> {
  static const _pageSize = 100;
  var _query = '';
  var _filter = 'all';
  var _limit = _pageSize;
  Timer? _debounce;
  // The last page shown, kept on screen while a new search, filter or page loads.
  AdminMailAddresses200Response? _lastPage;

  _MailQuery get _key => (query: _query.trim(), filter: _filter, limit: _limit);

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearch(String v) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 280), () {
      if (!mounted) return;
      setState(() {
        _query = v;
        _limit = _pageSize;
      });
    });
  }

  void _setFilter(String f) => setState(() {
    _filter = f;
    _limit = _pageSize;
  });

  Future<void> _refresh() async {
    ref.invalidate(_adminMailReservedProvider);
    ref.invalidate(_adminMailProvider);
    try {
      await ref.read(_adminMailProvider(_key).future);
    } catch (_) {
      // The page shows the error.
    }
  }

  /// Lifts a workspace-wide mail pause (D-551) and its addresses' automatic pauses.
  Future<void> _resumeWorkspace(AdminMailAddress a) async {
    final l10n = context.l10n;
    final orgId = a.orgId;
    if (orgId == null) return;
    final ok = await showConfirm(
      context: context,
      icon: LucideIcons.play,
      title: l10n.adminMailResumeWorkspace,
      message: a.workspacePauseReason == null ? a.orgName : '${a.orgName}: ${a.workspacePauseReason}',
      confirmLabel: l10n.adminMailResumeWorkspace,
      confirmKey: const Key('confirmMailResumeWorkspace'),
    );
    if (!ok || !mounted) return;
    final resumed = await runGuarded(context, () => ref.read(backendProvider).resumeWorkspaceMail(orgId));
    if (resumed == null || !mounted) return;
    showSuccess(context, resumed ? l10n.adminMailResumedDone : l10n.adminMailAlreadyActive);
    ref.invalidate(_adminMailProvider);
  }

  Future<void> _setStatus(AdminMailAddress a, String status) async {
    final l10n = context.l10n;
    final lifting = status == 'active';
    final ok = await showConfirm(
      context: context,
      icon: lifting ? LucideIcons.play : LucideIcons.pause,
      title: lifting ? l10n.adminMailLiftTitle(a.address) : l10n.adminMailPauseTitle(a.address),
      message: a.autoPaused && lifting ? l10n.adminMailLiftBody : null,
      confirmLabel: lifting ? l10n.adminMailLift : l10n.adminMailPause,
      destructive: !lifting,
      confirmKey: const Key('confirmMailStatus'),
    );
    if (!ok || !mounted) return;
    final done = await runGuarded(context, () => ref.read(backendProvider).setMailAddressStatus(a.id, status));
    if (done == null || !mounted) return;
    showSuccess(context, lifting ? l10n.adminMailLiftedDone : l10n.adminMailPausedDone);
    ref.invalidate(_adminMailProvider);
  }

  Future<void> _reserved(List<String> current) async {
    final l10n = context.l10n;
    // Not disposed: the pop animation still builds with it (as in links_screen.dart).
    final c = TextEditingController(text: current.join('\n'));
    final saved = await showAdaptiveSheet<bool>(
      context: context,
      builder: (s) => FormSheet(
        icon: LucideIcons.shieldAlert,
        title: l10n.adminMailReserved,
        subtitle: l10n.adminMailReservedHelp,
        submitLabel: l10n.save,
        submitKey: const Key('saveMailReserved'),
        onSubmit: () async {
          final names = c.text.split(RegExp(r'[\s,]+')).where((n) => n.isNotEmpty).toList();
          final done = await runGuarded(s, () => ref.read(backendProvider).setMailReservedNames(names));
          if (done != null && s.mounted) Navigator.pop(s, true);
        },
        children: [
          TextField(
            key: const Key('mailReservedNames'),
            controller: c,
            minLines: 3,
            maxLines: 8,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(labelText: l10n.adminMailReserved, alignLabelWithHint: true),
          ),
        ],
      ),
    );
    if (saved != true || !mounted) return;
    showSuccess(context, l10n.saved);
    ref.invalidate(_adminMailReservedProvider);
  }

  bool _matches(AdminMailAddress a, String filter) => switch (filter) {
    'active' => a.status == AdminMailAddressStatusEnum.active,
    'paused' => a.status == AdminMailAddressStatusEnum.paused,
    'retired' => a.status == AdminMailAddressStatusEnum.retired,
    _ => true,
  };

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(_adminMailProvider(_key));
    if (value.hasValue) _lastPage = value.value;
    return AsyncView<AdminMailAddresses200Response>(
      value: value.isLoading && _lastPage != null ? AsyncValue.data(_lastPage!) : value,
      onRetry: _refresh,
      loading: const SkeletonPage(
        maxWidth: kAdminContentMaxWidth,
        children: [
          SkeletonCard(height: 72),
          SkeletonCard(height: 88),
          SkeletonCard(height: 72),
          SkeletonSectionHeader(),
          SkeletonGroupedCard(count: 5, row: SkeletonRow(trailing: SkeletonTrailing.none)),
        ],
      ),
      data: _content,
    );
  }

  Widget _content(AdminMailAddresses200Response page) {
    final l10n = context.l10n;
    final items = page.items;
    final reserved = ref.watch(_adminMailReservedProvider).value ?? const <String>[];
    // The server counts and searches every address; only an older server leaves it to the
    // loaded rows.
    final c = page.counts;
    final q = _query.trim().toLowerCase();
    final shown = c != null
        ? items
        : [
            for (final a in items)
              if (_matches(a, _filter) &&
                  (q.isEmpty ||
                      a.address.toLowerCase().contains(q) ||
                      a.botName.toLowerCase().contains(q) ||
                      a.orgName.toLowerCase().contains(q)))
                a,
          ];
    const filters = ['all', 'active', 'paused', 'retired'];
    final counts = c != null
        ? {'all': c.all, 'active': c.active, 'paused': c.paused, 'retired': c.retired}
        : {for (final f in filters) f: items.where((a) => _matches(a, f)).length};
    final paused = counts['paused']!;
    final autoPaused = c?.autoPaused ?? items.where((a) => a.autoPaused).length;
    final workspacePaused = c?.workspacePaused ?? items.where((a) => a.workspacePaused == true).length;
    final total = page.total ?? shown.length;
    final searching = _query.trim().isNotEmpty || _filter != 'all';
    final daily = page.daily ?? const <AdminMailAddresses200ResponseDailyInner>[];
    return AdminSectionList(
      onRefresh: _refresh,
      children: [
        AdminSectionHeader(section: AdminSection.mail, onRefresh: _refresh),
        AdminStatStrip(
          maxColumns: 4,
          stats: [
            AdminStat(label: l10n.adminMailAddressesStat, value: '${counts['all']}', icon: LucideIcons.mail),
            AdminStat(
              label: l10n.adminMailPausedStat,
              value: '$paused',
              icon: LucideIcons.pause,
              tone: autoPaused > 0 ? AdminTone.negative : (paused > 0 ? AdminTone.warning : null),
              onTap: paused > 0 ? () => _setFilter('paused') : null,
            ),
            AdminStat(
              key: const Key('adminMailWorkspacePaused'),
              label: l10n.adminMailWorkspacePaused,
              value: '$workspacePaused',
              icon: LucideIcons.octagonPause,
              tone: workspacePaused > 0 ? AdminTone.negative : null,
            ),
            AdminStat(label: l10n.adminMailReserved, value: '${reserved.length}', icon: LucideIcons.shieldAlert),
          ],
        ),
        _SendingCard(sent: page.sentToday ?? 0, ceiling: page.sendCeiling),
        if (daily.isNotEmpty) ...[
          const SizedBox(height: AppSpace.sm),
          _VolumeCard(days: daily),
        ],
        const SizedBox(height: AppSpace.sm),
        AdminAnchor(id: AdminAnchors.reservedNames, child: _ReservedCard(names: reserved, onEdit: () => _reserved(reserved))),
        SectionHeader(title: l10n.adminMailAddressesStat, count: '${counts['all']}'),
        if (items.isEmpty && !searching)
          AdminEmptyCard(key: const Key('adminMailEmpty'), icon: LucideIcons.mailbox, message: l10n.adminMailNone)
        else ...[
          AdminListToolbar(
            search: AdminSearchField(key: const Key('adminMailSearch'), hint: l10n.adminMailSearch, onChanged: _onSearch),
            filters: AdminFilterChips<String>(
              values: filters,
              labels: {
                'all': l10n.adminMailFilterAll,
                'active': l10n.adminMailStatusActive,
                'paused': l10n.adminMailStatusPaused,
                'retired': l10n.adminMailStatusRetired,
              },
              counts: counts,
              selected: _filter,
              onSelected: _setFilter,
            ),
          ),
          if (shown.isEmpty)
            AdminEmptyCard(key: const Key('adminMailNoMatch'), icon: LucideIcons.searchX, message: l10n.adminMailNoMatch)
          else ...[
            if (total > shown.length)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.xs),
                child: Text(
                  l10n.adminLiveShowingFirst(shown.length, total),
                  key: const Key('adminMailShowing'),
                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
              ),
            _list(shown),
            if (page.hasMore == true)
              Padding(
                padding: const EdgeInsets.only(top: AppSpace.md),
                child: Center(
                  child: OutlinedButton(
                    key: const Key('adminMailLoadMore'),
                    onPressed: () => setState(() => _limit += _pageSize),
                    child: Text(l10n.adminMailLoadMore),
                  ),
                ),
              ),
          ],
        ],
      ],
    );
  }

  (String, AdminTone) _status(AdminMailAddress a) {
    final l10n = context.l10n;
    return switch (a.status) {
      AdminMailAddressStatusEnum.active => (l10n.adminMailStatusActive, AdminTone.positive),
      AdminMailAddressStatusEnum.paused => (l10n.adminMailStatusPaused, AdminTone.warning),
      AdminMailAddressStatusEnum.retired => (l10n.adminMailStatusRetired, AdminTone.neutral),
    };
  }

  Widget _list(List<AdminMailAddress> items) {
    final l10n = context.l10n;
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    List<Widget> pills(AdminMailAddress a) {
      final (text, tone) = _status(a);
      return [
        if (!a.autoPaused) AdminStatusPill(text, tone: tone),
        if (a.autoPaused) AdminStatusPill(l10n.adminMailAutoPaused, tone: AdminTone.negative, icon: LucideIcons.octagonPause),
        if (a.workspacePaused == true)
          Tooltip(
            message: a.workspacePauseReason == null ? l10n.adminMailWorkspacePaused : l10n.adminMailWorkspacePausedWhy(a.workspacePauseReason!),
            child: AdminStatusPill(
              l10n.adminMailWorkspacePaused,
              key: Key('adminMailWorkspacePaused-${a.id}'),
              tone: AdminTone.negative,
              icon: LucideIcons.building2,
            ),
          ),
      ];
    }

    String percent(int part, int of) {
      if (of <= 0) return '0%';
      final p = part / of * 100;
      return '${p >= 10 || p == p.roundToDouble() ? p.round() : p.toStringAsFixed(1)}%';
    }

    Widget health(AdminMailAddress a) {
      final bad = a.bounced30d > 0 || a.complained30d > 0;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.adminMailHealth(a.sent30d, a.bounced30d, a.complained30d),
            style: bad && a.complained30d > 0 ? muted?.copyWith(color: context.appColors.negative) : muted,
          ),
          if (a.sent30d > 0 && bad)
            Text(
              l10n.adminMailRates(percent(a.bounced30d, a.sent30d), percent(a.complained30d, a.sent30d)),
              key: Key('adminMailRates-${a.id}'),
              style: muted?.copyWith(fontWeight: FontWeight.w600),
            ),
          if (a.workspacePaused == true && a.workspacePauseReason != null)
            Text(l10n.adminMailWorkspacePausedWhy(a.workspacePauseReason!), style: muted?.copyWith(color: context.appColors.negative)),
        ],
      );
    }

    return AdminDataList<AdminMailAddress>(
      items: items,
      itemKey: (a) => Key('adminMail-${a.id}'),
      title: (a) => a.address,
      leading: (c, a) => AdminAvatar(a.botName, tone: a.autoPaused ? AdminTone.negative : null),
      subtitle: (c, a) => l10n.adminMailBotIn(a.botName, a.orgName),
      badges: (c, a) => [...pills(a), SizedBox(width: double.infinity, child: health(a))],
      trailing: (c, a) => a.status == AdminMailAddressStatusEnum.retired && a.workspacePaused != true
          ? const SizedBox(width: 40)
          : AdminActionsMenu(
              key: Key('adminMailMenu-${a.id}'),
              actions: [
                if (a.workspacePaused == true && a.orgId != null)
                  AdminMenuAction(
                    key: Key('adminMailResumeWorkspace-${a.id}'),
                    label: l10n.adminMailResumeWorkspace,
                    icon: LucideIcons.play,
                    onSelected: () => _resumeWorkspace(a),
                  ),
                if (a.status == AdminMailAddressStatusEnum.active)
                  AdminMenuAction(
                    key: Key('adminMailStatus-${a.id}'),
                    label: l10n.adminMailPause,
                    icon: LucideIcons.pause,
                    destructive: true,
                    onSelected: () => _setStatus(a, 'paused'),
                  )
                else if (a.status == AdminMailAddressStatusEnum.paused)
                  AdminMenuAction(
                    key: Key('adminMailStatus-${a.id}'),
                    label: l10n.adminMailLift,
                    icon: LucideIcons.play,
                    onSelected: () => _setStatus(a, 'active'),
                  ),
              ],
            ),
      columns: [
        AdminColumn(
          label: l10n.adminMailColAddress,
          flex: 4,
          cell: (c, a) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(a.address, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(l10n.adminMailBotIn(a.botName, a.orgName), maxLines: 1, overflow: TextOverflow.ellipsis, style: muted),
            ],
          ),
        ),
        AdminColumn(
          label: l10n.adminMailColStatus,
          flex: 3,
          cell: (c, a) => Wrap(spacing: 4, runSpacing: 4, children: pills(a)),
        ),
        AdminColumn(label: l10n.adminMailColHealth, flex: 4, cell: (c, a) => health(a)),
      ],
    );
  }
}

/// The last 24 hours of sending across every workspace, against the day's ceiling.
class _SendingCard extends StatelessWidget {
  const _SendingCard({required this.sent, required this.ceiling});
  final int sent;
  final int? ceiling;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final max = ceiling;
    final fraction = max == null || max <= 0 ? null : sent / max;
    return AppCard(
      key: const Key('mailSentToday'),
      padding: const EdgeInsets.all(AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.sendDir, size: 16, color: context.colorScheme.onSurfaceVariant),
              const SizedBox(width: AppSpace.xs),
              Expanded(child: Text(l10n.adminMailSending24h, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))),
              if (max == null) AdminStatusPill(l10n.adminMailNoCeiling),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          AdminMeter(
            fraction: fraction,
            start: max == null ? l10n.adminMailSent24hNoCeiling(sent) : l10n.adminMailSent24h(sent, max),
            end: fraction == null ? null : l10n.adminMailPercentUsed((fraction * 100).round()),
          ),
        ],
      ),
    );
  }
}

/// Mail sent by every workspace per UTC day for 30 days, with bounces and spam reports.
class _VolumeCard extends StatelessWidget {
  const _VolumeCard({required this.days});
  final List<AdminMailAddresses200ResponseDailyInner> days;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final scheme = context.colorScheme;
    final colors = context.appColors;
    final series = [
      (l10n.adminMailSeriesSent, scheme.primary, [for (final d in days) d.sent.toDouble()]),
      (l10n.adminMailSeriesBounced, colors.warning, [for (final d in days) d.bounced.toDouble()]),
      (l10n.adminMailSeriesComplained, colors.negative, [for (final d in days) d.complained.toDouble()]),
    ];
    final peak = series.expand((s) => s.$3).fold<double>(0, math.max);
    final top = peak <= 0 ? 1.0 : (peak * 1.15).ceilToDouble();
    final axis = context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant, fontFeatures: AppText.tabular);
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    final tipStyle = context.textTheme.labelMedium!.copyWith(color: scheme.onInverseSurface, fontFeatures: AppText.tabular, height: 1.45);
    DateTime? day(int i) => i < 0 || i >= days.length ? null : DateTime.tryParse(days[i].day);
    final every = (days.length / 6).ceil().clamp(1, 31);
    final chart = LineChart(
      LineChartData(
        minX: 0,
        maxX: math.max(days.length - 1, 1).toDouble(),
        minY: 0,
        maxY: top,
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: top / 3,
          getDrawingHorizontalLine: (_) => FlLine(color: colors.hairline, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: top / 3,
              getTitlesWidget: (v, _) => Padding(
                padding: const EdgeInsetsDirectional.only(end: 6),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(v.round().humanizedCount(locale), maxLines: 1, style: axis),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: 1,
              getTitlesWidget: (v, _) {
                final i = v.round();
                final d = day(i);
                if (i != v || d == null || (days.length - 1 - i) % every != 0) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(DateFormat.MMMd(locale).format(d), maxLines: 1, softWrap: false, style: axis),
                );
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => scheme.inverseSurface,
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            getTooltipItems: (spots) => [
              for (final (k, spot) in spots.indexed)
                k == 0
                    ? LineTooltipItem(
                        day(spot.x.toInt())?.formattedWeekdayDate(context) ?? '',
                        tipStyle.copyWith(fontWeight: FontWeight.w700),
                        textAlign: TextAlign.start,
                        children: [
                          for (final s in series) ...[
                            TextSpan(text: '\n● ', style: tipStyle.copyWith(color: s.$2)),
                            TextSpan(text: '${s.$1}  ', style: tipStyle),
                            TextSpan(
                              text: s.$3[spot.x.toInt()].round().humanizedCount(locale),
                              style: tipStyle.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ],
                      )
                    : null,
            ],
          ),
        ),
        lineBarsData: [
          for (final s in series)
            LineChartBarData(
              spots: [for (final (i, v) in s.$3.indexed) FlSpot(i.toDouble(), v)],
              color: s.$2,
              barWidth: 2.5,
              dotData: const FlDotData(show: false),
            ),
        ],
      ),
    );
    int sum(int Function(AdminMailAddresses200ResponseDailyInner) f) => days.fold(0, (t, d) => t + f(d));
    final sent = sum((d) => d.sent);
    return AppCard(
      key: const Key('adminMailVolume'),
      padding: const EdgeInsets.all(AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.chartLine, size: 16, color: scheme.onSurfaceVariant),
              const SizedBox(width: AppSpace.xs),
              Expanded(child: Text(l10n.adminMailVolumeTitle, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            '${l10n.adminMailVolumeHelp} · ${l10n.adminMailHealth(sent, sum((d) => d.bounced), sum((d) => d.complained))}',
            style: muted,
          ),
          const SizedBox(height: AppSpace.sm),
          Semantics(
            container: true,
            image: true,
            label: l10n.adminMailVolumeTitle,
            child: ExcludeSemantics(child: SizedBox(height: 180, child: chart)),
          ),
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.md,
            runSpacing: AppSpace.xxs,
            children: [
              for (final s in series)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 10, height: 10, decoration: BoxDecoration(color: s.$2, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text(s.$1, style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant)),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The instance's reserved names as chips, with an edit sheet behind a tap.
class _ReservedCard extends StatelessWidget {
  const _ReservedCard({required this.names, required this.onEdit});
  final List<String> names;
  final VoidCallback onEdit;

  static const _shown = 12;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    return AppCard(
      key: const Key('mailReserved'),
      onTap: onEdit,
      padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.md, AppSpace.sm, AppSpace.xs, AppSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.shieldAlert, size: 16, color: scheme.onSurfaceVariant),
              const SizedBox(width: AppSpace.xs),
              Expanded(child: Text(l10n.adminMailReserved, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))),
              TextButton.icon(onPressed: onEdit, icon: const Icon(LucideIcons.pencil, size: 16), label: Text(l10n.edit)),
            ],
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSpace.sm),
            child: names.isEmpty
                ? Text(l10n.adminMailReservedNone, style: muted)
                : Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final n in names.take(_shown))
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(AppRadius.pill)),
                          child: Text(n, style: context.textTheme.labelMedium),
                        ),
                      if (names.length > _shown)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(l10n.adminMailReservedMore(names.length - _shown), style: muted),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
