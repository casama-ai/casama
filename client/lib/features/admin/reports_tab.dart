import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../moderation/report_sheet.dart';
import '../settings/support_screen.dart' show feedbackKindIcon, feedbackKindLabel, supportTopicLabel;
import '../../ui/adaptive_modal.dart';
import 'admin_jumps.dart';
import 'admin_nav.dart';
import 'support_ticket_sheet.dart';
import 'ui/admin_day_bars.dart';
import 'ui/admin_more_button.dart';
import 'ui/admin_ui.dart';

typedef _ReportsQuery = ({String status, String? kind, int limit});
final _contentReportsProvider = FutureProvider.autoDispose.family<ContentReportList, _ReportsQuery>(
  (r, q) => r.watch(backendProvider).adminContentReports(status: q.status, targetKind: q.kind, limit: q.limit),
);
final _reportedLinksProvider = FutureProvider.autoDispose<List<ReportedCreation>>(
  (r) => r.watch(backendProvider).adminReportedLinks(),
);
const _supportPageSize = 100;
typedef _TicketsQuery = ({String status, String query, int limit});
typedef _FeedbackQuery = ({String status, String query, int limit});
final _ticketsProvider = FutureProvider.autoDispose.family<SupportTicketList, _TicketsQuery>(
  (r, q) => r.watch(backendProvider).adminSupportTickets(status: q.status, query: q.query, limit: q.limit),
);
final _feedbackProvider = FutureProvider.autoDispose.family<FeedbackList, _FeedbackQuery>(
  (r, q) => r.watch(backendProvider).adminFeedback(status: q.status, query: q.query, limit: q.limit),
);
final _supportWebProvider = FutureProvider.autoDispose<SupportWebStats>(
  (r) => r.watch(backendProvider).adminSupportWebStats(),
);

/// A reason the server sent as text ('phishing'), in words when the app knows it.
String _reasonText(BuildContext context, String raw) {
  for (final r in ReportReason.values) {
    if (r.value == raw) return reportReasonLabel(context, r);
  }
  final words = raw.replaceAll(RegExp(r'[_\-]+'), ' ').trim();
  return words.isEmpty ? raw : words[0].toUpperCase() + words.substring(1);
}

/// Admin console > Reports (D-301): what people reported inside the app, then public links people
/// reported (D-281). Each report can be dealt with (optionally suspending the workspace) or dismissed.
class ReportsTab extends ConsumerStatefulWidget {
  const ReportsTab({super.key});

  @override
  ConsumerState<ReportsTab> createState() => _ReportsTabState();
}

class _ReportsTabState extends ConsumerState<ReportsTab> {
  var _kind = 'all';
  // open, or done (acted on and dismissed), newest decision first.
  var _status = 'open';
  var _limit = _supportPageSize;
  ContentReportList? _lastPage;

  _ReportsQuery get _key => (status: _status, kind: _kind == 'all' ? null : _apiKind(_kind), limit: _limit);

  /// The server's name for a kind filter (`galleryItem` → `gallery_item`).
  static String _apiKind(String name) => ReportTargetKind.values.firstWhere((k) => k.name == name).value;

  String _kindLabel(ReportTargetKind k) => switch (k) {
    ReportTargetKind.message => context.l10n.reportKindReply,
    ReportTargetKind.bot => context.l10n.reportKindBot,
    ReportTargetKind.user => context.l10n.reportKindPerson,
    ReportTargetKind.galleryItem => context.l10n.reportKindGallery,
    ReportTargetKind.workspace => context.l10n.reportKindWorkspace,
  };

  Future<void> _refresh() async {
    ref.invalidate(_reportedLinksProvider);
    ref.invalidate(_contentReportsProvider);
    try {
      await ref.read(_contentReportsProvider(_key).future);
    } catch (_) {
      // The page shows the error.
    }
  }

  /// [choice] is 'actioned', 'suspend' or 'dismiss'. Suspending asks first.
  Future<void> _review(ContentReport r, String choice) async {
    final l10n = context.l10n;
    if (choice == 'suspend') {
      final ok = await adminConfirm(
        context,
        title: l10n.adminReportsSuspendTitle(r.targetOrgName ?? ''),
        message: l10n.adminReportsSuspendBody,
        confirmLabel: l10n.adminReportsSuspend,
        destructive: true,
        confirmKey: const Key('confirmReportSuspend'),
      );
      if (!ok || !mounted) return;
    }
    final ok = await runGuarded(context, () async {
      await ref.read(backendProvider).reviewContentReport(r.id, actioned: choice != 'dismiss', suspendWorkspace: choice == 'suspend');
      return true;
    });
    if (ok != true || !mounted) return;
    showSuccess(context, switch (choice) {
      'suspend' => l10n.adminReportsSuspendedDone,
      'dismiss' => l10n.adminReportsDismissedDone,
      _ => l10n.adminReportsActionedDone,
    });
    ref.invalidate(_contentReportsProvider);
  }

  Future<void> _takeDown(ReportedCreation c) async {
    final l10n = context.l10n;
    final down = !c.takenDown;
    if (down) {
      final ok = await adminConfirm(
        context,
        title: l10n.adminReportsTakeDownTitle(c.title),
        message: l10n.adminReportsTakeDownBody,
        confirmLabel: l10n.reportsTakeDown,
        destructive: true,
        confirmKey: const Key('confirmTakeDown'),
      );
      if (!ok || !mounted) return;
    }
    final ok = await runGuarded(context, () async {
      await ref.read(backendProvider).takeDownLink(c.id, down);
      return true;
    });
    if (ok != true || !mounted) return;
    showSuccess(context, down ? l10n.adminReportsTakenDownDone : l10n.adminReportsRestoredDone);
    ref.invalidate(_reportedLinksProvider);
  }

  /// A page the phishing and malware check held (D-550): visitors see it again.
  Future<void> _approve(ReportedCreation c) async {
    final ok = await runGuarded(context, () async {
      await ref.read(backendProvider).approveHeldLink(c.id);
      return true;
    });
    if (ok != true || !mounted) return;
    showSuccess(context, context.l10n.adminReportsApprovedDone);
    ref.invalidate(_reportedLinksProvider);
  }

  /// Opens a short-lived preview on the sandboxed pages origin so an owner can inspect the link.
  Future<void> _preview(ReportedCreation c) async {
    final url = await runGuarded(context, () => ref.read(backendProvider).previewReportedLink(c.id));
    if (url == null || !mounted) return;
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(_contentReportsProvider(_key));
    if (value.hasValue) _lastPage = value.value;
    return AsyncView<ContentReportList>(
      value: value.isLoading && _lastPage != null ? AsyncValue.data(_lastPage!) : value,
      onRetry: () => ref.invalidate(_contentReportsProvider(_key)),
      loading: const SkeletonPage(
        maxWidth: kAdminContentMaxWidth,
        children: [
          SkeletonSectionHeader(),
          SkeletonCard(height: 150),
          SkeletonCard(height: 150),
          SkeletonSectionHeader(),
          SkeletonGroupedCard(count: 2, row: SkeletonRow(trailing: SkeletonTrailing.button)),
        ],
      ),
      data: _content,
    );
  }

  Widget _content(ContentReportList page) {
    final l10n = context.l10n;
    final items = page.items;
    // The server counts every report; an older server sends only the open page.
    final byKind = page.countsByKind;
    int kindCount(ReportTargetKind k) => byKind?[k.value] ?? items.where((r) => r.targetKind == k).length;
    final kinds = [for (final k in ReportTargetKind.values) if (kindCount(k) > 0) k];
    final all = byKind?.values.fold<int>(0, (n, v) => n + v) ?? items.length;
    final counts = page.counts;
    final total = page.total;
    return AdminSectionList(
      onRefresh: _refresh,
      children: [
        AdminSectionHeader(section: AdminSection.trustSafety, onRefresh: _refresh),
        SectionHeader(title: l10n.reportsInApp, count: '${counts?.open ?? (_status == 'open' ? items.length : '…')}'),
        if (counts != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.sm),
            child: AdminFilterChips<String>(
              key: const Key('reportsStatus'),
              values: const ['open', 'done'],
              labels: const {'open': 'Open', 'done': 'Done'},
              counts: {'open': counts.open, 'done': counts.done},
              selected: _status,
              onSelected: (v) => setState(() {
                _status = v;
                _kind = 'all';
                _limit = _supportPageSize;
              }),
            ),
          ),
        if (items.isEmpty && _kind == 'all')
          AdminEmptyCard(icon: LucideIcons.shieldCheck, message: _status == 'open' ? l10n.reportsNone : 'No handled reports yet.')
        else ...[
          if (kinds.length > 1 || _kind != 'all')
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpace.sm),
              child: AdminFilterChips<String>(
                values: ['all', for (final k in kinds) k.name],
                labels: {'all': l10n.adminReportsAll, for (final k in kinds) k.name: _kindLabel(k)},
                counts: {'all': all, for (final k in kinds) k.name: kindCount(k)},
                selected: _kind,
                onSelected: (v) => setState(() {
                  _kind = v;
                  _limit = _supportPageSize;
                }),
              ),
            ),
          if (items.isEmpty)
            AdminEmptyCard(icon: LucideIcons.searchX, message: l10n.adminReportsNoMatch)
          else ...[
            if (adminShowingSummary(items.length, total) case final summary?)
              Padding(padding: const EdgeInsets.only(bottom: AppSpace.xs), child: Text(summary, style: context.textTheme.bodySmall)),
            Column(
              spacing: AppSpace.sm,
              children: [
                for (final r in items)
                  _ReportCard(
                    key: Key('contentReport-${r.id}'),
                    report: r,
                    kind: _kindLabel(r.targetKind),
                    onReview: (choice) => _review(r, choice),
                  ),
              ],
            ),
            if (page.hasMore == true)
              AdminMoreButton(key: const Key('reportsLoadMore'), onPressed: () => setState(() => _limit += _supportPageSize)),
          ],
        ],
        SectionHeader(title: l10n.reportsPublicLinks),
        switch (ref.watch(_reportedLinksProvider)) {
          AsyncData(:final value) when value.isEmpty => AdminEmptyCard(icon: LucideIcons.shieldCheck, message: l10n.reportsNoLinks),
          AsyncData(:final value) => _links(value),
          AsyncError(:final error) => AdminEmptyCard(icon: LucideIcons.circleAlert, message: errorText(context, error)),
          _ => const SkeletonGroupedCard(count: 2, row: SkeletonRow(trailing: SkeletonTrailing.button)),
        },
      ],
    );
  }

  Widget _links(List<ReportedCreation> list) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    return GroupedCard(
      children: [
        for (final c in list)
          _link(c, l10n, scheme, muted),
      ],
    );
  }

  Widget _link(ReportedCreation c, AppLocalizations l10n, ColorScheme scheme, TextStyle? muted) {
    final held = c.held ?? false;
    // The automatic check's own report says the same as the held reason below; no need for both.
    final showReason = !(held && c.lastReason.startsWith('Automatic check:'));
    return Padding(
            key: Key('reportedLink-${c.id}'),
            padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.md, 12, AppSpace.xs, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  c.takenDown ? LucideIcons.eyeOff : (held ? LucideIcons.shieldAlert : LucideIcons.link),
                  size: 18,
                  color: c.takenDown ? scheme.onSurfaceVariant : (held ? scheme.error : context.appColors.warning),
                ),
                const SizedBox(width: AppSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.title, style: context.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(
                        [c.orgName, if ((c.siteHost ?? '').isNotEmpty) c.siteHost!].join(' · '),
                        style: muted,
                      ),
                      if (held && (c.heldReason ?? '').isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          l10n.adminReportsHeldReason(c.heldReason!),
                          key: Key('reportedLinkHeld-${c.id}'),
                          style: muted,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (held) AdminStatusPill(l10n.adminReportsHeld, tone: AdminTone.negative, icon: LucideIcons.shieldAlert),
                          AdminStatusPill(l10n.reportsCount(c.reports), tone: c.reports >= 3 ? AdminTone.negative : AdminTone.warning),
                          if (showReason) AdminStatusPill(_reasonText(context, c.lastReason)),
                          if (c.takenDown) AdminStatusPill(l10n.adminReportsTakenDown, tone: AdminTone.neutral, icon: LucideIcons.eyeOff),
                          TimeAgo(c.lastReportedAt, style: muted),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      key: Key('reportedLinkView-${c.id}'),
                      icon: const Icon(LucideIcons.externalLink, size: 15),
                      label: Text(l10n.adminReportsView),
                      onPressed: () => _preview(c),
                    ),
                    const SizedBox(height: AppSpace.xs),
                    if (held && !c.takenDown) ...[
                      FilledButton.tonal(key: Key('reportedLinkApprove-${c.id}'), onPressed: () => _approve(c), child: Text(l10n.adminReportsApprove)),
                      const SizedBox(height: AppSpace.xs),
                    ],
                    c.takenDown
                        ? TextButton(key: Key('reportedLinkToggle-${c.id}'), onPressed: () => _takeDown(c), child: Text(l10n.reportsRestore))
                        : OutlinedButton(
                            key: Key('reportedLinkToggle-${c.id}'),
                            style: OutlinedButton.styleFrom(foregroundColor: scheme.error),
                            onPressed: () => _takeDown(c),
                            child: Text(l10n.reportsTakeDown),
                          ),
                  ],
                ),
              ],
            ),
          );
  }
}

/// One report: what and why, the reported text in a quote, the reporter's note, who and when, and
/// what to do about it.
class _ReportCard extends StatefulWidget {
  const _ReportCard({super.key, required this.report, required this.kind, required this.onReview});
  final ContentReport report;
  final String kind;
  final ValueChanged<String> onReview;

  @override
  State<_ReportCard> createState() => _ReportCardState();
}

class _ReportCardState extends State<_ReportCard> {
  var _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r = widget.report;
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    final snapshot = r.snapshot?.trim() ?? '';
    final note = r.note?.trim() ?? '';
    final tone = r.sameTarget >= 3 ? AdminTone.negative : AdminTone.warning;
    Widget meta(IconData icon, Widget child) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [Icon(icon, size: 14, color: scheme.onSurfaceVariant), const SizedBox(width: 4), Flexible(child: child)],
    );
    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.md, AppSpace.md, AppSpace.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: adminToneColor(context, tone).withValues(alpha: 0.14), borderRadius: BorderRadius.circular(AppRadius.icon)),
                child: Icon(LucideIcons.flag, size: 16, color: adminToneColor(context, tone)),
              ),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.kind, style: muted),
                    Text(reportReasonLabel(context, r.reason), style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              if (r.sameTarget > 1) ...[const SizedBox(width: AppSpace.xs), AdminStatusPill(l10n.reportsCount(r.sameTarget), tone: tone)],
            ],
          ),
          if (snapshot.isNotEmpty) ...[
            const SizedBox(height: AppSpace.sm),
            LayoutBuilder(
              builder: (context, constraints) {
                final style = context.textTheme.bodyMedium;
                // Only offer "Show more" when the text runs past three lines.
                final painter = TextPainter(
                  text: TextSpan(text: snapshot, style: style),
                  maxLines: 3,
                  textDirection: Directionality.of(context),
                  textScaler: MediaQuery.textScalerOf(context),
                )..layout(maxWidth: (constraints.maxWidth - 15).clamp(0, double.infinity));
                final long = painter.didExceedMaxLines;
                painter.dispose();
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    border: BorderDirectional(start: BorderSide(color: adminToneColor(context, tone), width: 3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(snapshot, style: style, maxLines: _expanded ? null : 3, overflow: _expanded ? null : TextOverflow.ellipsis),
                      if (long)
                        GestureDetector(
                          onTap: () => setState(() => _expanded = !_expanded),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              _expanded ? l10n.adminReportsShowLess : l10n.adminReportsShowMore,
                              style: context.textTheme.labelMedium?.copyWith(color: scheme.primary, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ],
          if (note.isNotEmpty) ...[
            const SizedBox(height: AppSpace.sm),
            meta(LucideIcons.messageSquareText, Text('“$note”', style: context.textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic))),
          ],
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.md,
            runSpacing: 4,
            children: [
              if (r.targetOrgName case final String org) meta(LucideIcons.building2, Text(org, style: muted)),
              if (r.reporterEmail case final String email) meta(LucideIcons.user, Text(email, style: muted)),
              meta(LucideIcons.clock, TimeAgo(r.createdAt, style: muted)),
            ],
          ),
          const SizedBox(height: AppSpace.xs),
          Divider(height: AppSpace.md, color: context.appColors.hairline),
          if (r.status != ContentReportStatusEnum.open)
            Wrap(
              key: Key('reportDecision-${r.id}'),
              spacing: AppSpace.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                r.status == ContentReportStatusEnum.actioned
                    ? const AdminStatusPill('Acted on', tone: AdminTone.positive)
                    : const AdminStatusPill('Dismissed', tone: AdminTone.neutral),
                if (r.reviewedAt case final DateTime at) TimeAgo(at, style: muted),
              ],
            )
          else
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              FilledButton.tonalIcon(
                key: Key('reviewActioned-${r.id}'),
                onPressed: () => widget.onReview('actioned'),
                icon: const Icon(LucideIcons.check, size: 16),
                label: Text(l10n.reportMarkActioned),
              ),
              if (r.targetOrgId != null)
                OutlinedButton.icon(
                  key: Key('reviewSuspend-${r.id}'),
                  style: OutlinedButton.styleFrom(foregroundColor: scheme.error),
                  onPressed: () => widget.onReview('suspend'),
                  icon: const Icon(LucideIcons.ban, size: 16),
                  label: Text(l10n.adminReportsSuspend),
                ),
              TextButton.icon(
                key: Key('reviewDismiss-${r.id}'),
                onPressed: () => widget.onReview('dismiss'),
                icon: const Icon(LucideIcons.x, size: 16),
                label: Text(l10n.adminReportsDismiss),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Admin console > Support (D-303): messages people sent from Help & support, and the website
/// helper's day. The server counts and searches every ticket; a ticket opens with its message,
/// the owners' replies and a reply box (ADMIN-VISIBILITY-PLAN §4.6).
class SupportTicketsTab extends ConsumerStatefulWidget {
  const SupportTicketsTab({super.key});

  @override
  ConsumerState<SupportTicketsTab> createState() => _SupportTicketsTabState();
}

class _SupportTicketsTabState extends ConsumerState<SupportTicketsTab> {
  var _status = 'open';
  var _query = '';
  // What's typed: filters the loaded rows at once, before the server answers.
  var _typed = '';
  var _limit = _supportPageSize;
  Timer? _debounce;
  final _search = TextEditingController();
  // The last page shown, kept on screen while a new filter, search or page loads.
  SupportTicketList? _lastPage;

  _TicketsQuery get _key => (status: _status, query: _query, limit: _limit);

  @override
  void initState() {
    super.initState();
    final jump = ref.read(adminTicketsJumpProvider);
    if (jump != null && jump.isNotEmpty) {
      _search.text = jump;
      _query = jump;
      _typed = jump;
      _status = 'all';
      Future.microtask(() {
        if (mounted) ref.read(adminTicketsJumpProvider.notifier).set(null);
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String v) {
    setState(() => _typed = v);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 280), () {
      if (!mounted) return;
      setState(() {
        _query = v.trim();
        _limit = _supportPageSize;
      });
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(_supportWebProvider);
    ref.invalidate(_ticketsProvider);
    ref.invalidate(_feedbackProvider);
    try {
      await ref.read(_ticketsProvider(_key).future);
    } catch (_) {
      // The page shows the error.
    }
  }

  Future<void> _toggle(SupportTicketRow t) async {
    final l10n = context.l10n;
    final close = t.status == SupportTicketRowStatusEnum.open;
    final ok = await adminConfirm(
      context,
      title: close ? l10n.adminTicketCloseTitle(t.reference) : l10n.adminTicketReopenTitle(t.reference),
      message: close ? l10n.adminTicketCloseBody : l10n.adminTicketReopenBody,
      confirmLabel: close ? l10n.ticketClose : l10n.ticketReopen,
      confirmKey: const Key('confirmTicketToggle'),
    );
    if (!ok || !mounted) return;
    final done = await runGuarded(context, () async {
      await ref.read(backendProvider).setSupportTicketClosed(t.reference, close);
      return true;
    });
    if (done != true || !mounted) return;
    showSuccess(context, close ? l10n.adminTicketClosedDone : l10n.adminTicketReopenedDone);
    ref.invalidate(_ticketsProvider);
  }

  Future<void> _open(SupportTicketRow t) async {
    final nav = AdminNav.maybeOf(context);
    await showAdaptiveSheet<void>(
      context: context,
      builder: (_) => SupportTicketSheet(
        reference: t.reference,
        topicLabel: _topic,
        onOpenUser: nav?.onOpenUser == null ? null : (id) => nav!.onOpenUser!(id, source: 'support'),
        onOpenWorkspace: nav?.onOpenWorkspace == null ? null : (id) => nav!.onOpenWorkspace!(id, source: 'support'),
      ),
    );
    if (mounted) ref.invalidate(_ticketsProvider);
  }

  String _topic(String raw) {
    for (final t in SupportTopic.values) {
      if (t.value == raw) return supportTopicLabel(context, t);
    }
    return raw.isEmpty ? raw : raw[0].toUpperCase() + raw.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(_ticketsProvider(_key));
    if (value.hasValue) _lastPage = value.value;
    return AsyncView<SupportTicketList>(
      value: value.isLoading && _lastPage != null ? AsyncValue.data(_lastPage!) : value,
      onRetry: () => ref.invalidate(_ticketsProvider(_key)),
      loading: const SkeletonPage(
        maxWidth: kAdminContentMaxWidth,
        children: [
          SkeletonCard(height: 120),
          SkeletonSectionHeader(),
          SkeletonGroupedCard(count: 5, row: SkeletonRow(trailing: SkeletonTrailing.meta)),
        ],
      ),
      data: _content,
    );
  }

  Widget _content(SupportTicketList page) {
    final l10n = context.l10n;
    final t = _typed.trim().toLowerCase();
    final items = [
      for (final r in page.items)
        if (t.isEmpty ||
            r.reference.toLowerCase().contains(t) ||
            r.subject.toLowerCase().contains(t) ||
            (r.userEmail ?? '').toLowerCase().contains(t) ||
            // The server also matches the message text, which the list doesn't have.
            t == _query.toLowerCase())
          r,
    ];
    // The server counts every ticket matching the search; an older server sends only the page.
    final c = page.counts;
    final counts = <String, int>{
      if (c != null) ...{'open': c.open, 'closed': c.closed, 'all': c.all} else _status: items.length,
    };
    final total = page.total;
    return AdminSectionList(
      onRefresh: _refresh,
      children: [
        AdminSectionHeader(section: AdminSection.support, onRefresh: _refresh),
        if (ref.watch(_supportWebProvider).value case final SupportWebStats w) ...[
          _SupportWebCard(stats: w),
          const SizedBox(height: AppSpace.sm),
        ],
        if (page.stats case final SupportTicketStats s) _TicketStatsCard(stats: s),
        SectionHeader(title: l10n.tickets, count: total == null ? null : '$total'),
        AdminListToolbar(
          search: AdminSearchField(key: const Key('ticketSearch'), controller: _search, hint: l10n.adminTicketsSearch, onChanged: _onSearch),
          filters: AdminFilterChips<String>(
            values: const ['open', 'closed', 'all'],
            labels: {'open': l10n.ticketsOpen, 'closed': l10n.ticketsClosed, 'all': l10n.ticketsAll},
            counts: counts,
            selected: _status,
            onSelected: (v) => setState(() {
              _status = v;
              _limit = _supportPageSize;
            }),
          ),
        ),
        if (items.isEmpty && _typed.trim().isEmpty)
          AdminEmptyCard(icon: LucideIcons.inbox, message: l10n.ticketsNone)
        else if (items.isEmpty)
          AdminEmptyCard(key: const Key('ticketNoMatch'), icon: LucideIcons.searchX, message: l10n.adminTicketsNoMatch)
        else ...[
          if (adminShowingSummary(items.length, total) case final summary?)
            Padding(padding: const EdgeInsets.only(bottom: AppSpace.xs), child: Text(summary, style: context.textTheme.bodySmall)),
          _list(items),
          if (page.hasMore == true)
            AdminMoreButton(key: const Key('ticketLoadMore'), onPressed: () => setState(() => _limit += _supportPageSize)),
        ],
        const _FeedbackSection(),
      ],
    );
  }

  Widget _list(List<SupportTicketRow> items) {
    final l10n = context.l10n;
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    Widget status(SupportTicketRow t) => t.status == SupportTicketRowStatusEnum.open
        ? AdminStatusPill(l10n.ticketsOpen, tone: AdminTone.info)
        : AdminStatusPill(l10n.ticketsClosed, tone: AdminTone.neutral);
    Widget? replied(SupportTicketRow t) => (t.replyCount ?? 0) > 0
        ? AdminStatusPill(t.replyCount == 1 ? '1 reply' : '${t.replyCount} replies', tone: AdminTone.positive)
        : null;
    String from(SupportTicketRow t) => t.userEmail ?? l10n.adminTicketsNoEmail;
    return AdminDataList<SupportTicketRow>(
      items: items,
      itemKey: (t) => Key('ticket-${t.reference}'),
      title: (t) => t.subject,
      subtitle: (c, t) => [t.reference, _topic(t.topic), from(t), ?t.orgName].join(' · '),
      badges: (c, t) => [status(t), ?replied(t), Padding(padding: const EdgeInsets.only(top: 2), child: TimeAgo(t.createdAt, style: muted))],
      onTap: _open,
      trailing: (c, t) => AdminActionsMenu(
        key: Key('ticketMenu-${t.reference}'),
        actions: [
          AdminMenuAction(
            key: Key('ticketOpen-${t.reference}'),
            label: 'Open and reply',
            icon: LucideIcons.messageSquareReply,
            onSelected: () => _open(t),
          ),
          AdminMenuAction(
            key: Key('ticketToggle-${t.reference}'),
            label: t.status == SupportTicketRowStatusEnum.open ? l10n.ticketClose : l10n.ticketReopen,
            icon: t.status == SupportTicketRowStatusEnum.open ? LucideIcons.mailCheck : LucideIcons.mailOpen,
            onSelected: () => _toggle(t),
          ),
          if (t.userId case final String id when AdminNav.maybeOf(context)?.onOpenUser != null)
            AdminMenuAction(
              key: Key('ticketUser-${t.reference}'),
              label: 'Open the person',
              icon: LucideIcons.user,
              onSelected: () => AdminNav.openUser(context, id, source: 'support'),
            ),
          if (t.orgId case final String id when AdminNav.maybeOf(context)?.onOpenWorkspace != null)
            AdminMenuAction(
              key: Key('ticketWorkspace-${t.reference}'),
              label: 'Open the workspace',
              icon: LucideIcons.boxes,
              onSelected: () => AdminNav.openWorkspace(context, id, source: 'support'),
            ),
        ],
      ),
      columns: [
        AdminColumn(
          label: l10n.adminTicketsColMessage,
          flex: 4,
          cell: (c, t) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(t.subject, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text('${t.reference}  ${_topic(t.topic)}', maxLines: 1, overflow: TextOverflow.ellipsis, style: muted),
            ],
          ),
        ),
        AdminColumn(
          label: l10n.adminTicketsColFrom,
          flex: 3,
          cell: (c, t) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(from(t), maxLines: 1, overflow: TextOverflow.ellipsis),
              if (t.orgName case final String org) Text(org, maxLines: 1, overflow: TextOverflow.ellipsis, style: muted),
            ],
          ),
        ),
        AdminColumn(
          label: l10n.adminTicketsColStatus,
          flex: 2,
          cell: (c, t) => Wrap(spacing: 4, runSpacing: 4, children: [status(t), ?replied(t)]),
        ),
        AdminColumn(label: l10n.adminTicketsColSent, flex: 2, cell: (c, t) => TimeAgo(t.createdAt, style: muted)),
      ],
    );
  }
}

/// Reply and resolution times, and tickets opened and closed each day, over the last 30 days.
class _TicketStatsCard extends StatelessWidget {
  const _TicketStatsCard({required this.stats});
  final SupportTicketStats stats;

  @override
  Widget build(BuildContext context) {
    final days = [for (final d in stats.days) d.day];
    return Column(
      key: const Key('ticketStats'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminStatStrip(
          maxColumns: 2,
          stats: [
            AdminStat(
              key: const Key('ticketFirstReply'),
              label: 'Median first reply (30 days)',
              value: adminMinutesLabel(stats.medianFirstReplyMinutes),
              icon: LucideIcons.messageSquareReply,
            ),
            AdminStat(
              key: const Key('ticketResolution'),
              label: 'Median time to close (30 days)',
              value: adminMinutesLabel(stats.medianResolutionMinutes),
              icon: LucideIcons.circleCheck,
            ),
          ],
        ),
        if (stats.days.any((d) => d.opened > 0 || d.closed > 0)) ...[
          const SizedBox(height: AppSpace.sm),
          AppCard(
            padding: const EdgeInsets.all(AppSpace.md),
            child: AdminDayBars(
              days: days,
              series: [
                AdminDaySeries('Opened', adminToneColor(context, AdminTone.info), [for (final d in stats.days) d.opened]),
                AdminDaySeries('Closed', adminToneColor(context, AdminTone.positive), [for (final d in stats.days) d.closed]),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpace.sm),
      ],
    );
  }
}

/// Feedback sent from Help & support (D-536): the message itself is here, not in an inbox. New,
/// read and done, with the sender, their workspace, plan and app version. The server counts and
/// searches all of it.
class _FeedbackSection extends ConsumerStatefulWidget {
  const _FeedbackSection();
  static const statuses = ['new', 'read', 'done', 'all'];

  @override
  ConsumerState<_FeedbackSection> createState() => _FeedbackSectionState();
}

class _FeedbackSectionState extends ConsumerState<_FeedbackSection> {
  var _status = 'new';
  var _query = '';
  // What's typed: filters the loaded rows at once, before the server answers.
  var _typed = '';
  var _limit = _supportPageSize;
  Timer? _debounce;
  final _search = TextEditingController();
  FeedbackList? _lastPage;

  _FeedbackQuery get _key => (status: _status, query: _query, limit: _limit);

  @override
  void initState() {
    super.initState();
    final jump = ref.read(adminFeedbackJumpProvider);
    if (jump != null && jump.isNotEmpty) {
      _search.text = jump;
      _query = jump;
      _typed = jump;
      _status = 'all';
      Future.microtask(() {
        if (mounted) ref.read(adminFeedbackJumpProvider.notifier).set(null);
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String v) {
    setState(() => _typed = v);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 280), () {
      if (!mounted) return;
      setState(() {
        _query = v.trim();
        _limit = _supportPageSize;
      });
    });
  }

  String _statusLabel(String s) {
    final l10n = context.l10n;
    return switch (s) {
      'new' => l10n.adminFeedbackNew,
      'read' => l10n.adminFeedbackRead,
      'done' => l10n.adminFeedbackDone,
      _ => l10n.adminFeedbackAll,
    };
  }

  Future<void> _set(FeedbackRow f, FeedbackStatus status) async {
    final done = await runGuarded(context, () async {
      await ref.read(backendProvider).setFeedbackStatus(f.id, status);
      return true;
    });
    if (done != true || !mounted) return;
    ref.invalidate(_feedbackProvider);
  }

  Future<void> _open(FeedbackRow f) async {
    final l10n = context.l10n;
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    if (f.status == FeedbackStatus.new_) unawaited(_set(f, FeedbackStatus.read));
    await showAdaptiveDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Row(
          children: [
            Icon(feedbackKindIcon(f.kind), size: 20),
            const SizedBox(width: AppSpace.xs),
            Expanded(child: Text(feedbackKindLabel(c, f.kind))),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SelectableText(f.message),
              const SizedBox(height: AppSpace.md),
              Text(_meta(f), style: muted),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: f.message));
              if (c.mounted) showMessage(c, l10n.copied);
            },
            child: Text(l10n.adminFeedbackCopy),
          ),
          TextButton(
            key: const Key('feedbackDone'),
            onPressed: () {
              Navigator.pop(c);
              _set(f, FeedbackStatus.done);
            },
            child: Text(l10n.adminFeedbackMarkDone),
          ),
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l10n.close)),
        ],
      ),
    );
  }

  /// Post it to the public ideas board in the owner's words (D-536).
  Future<void> _publish(FeedbackRow f) async {
    final l10n = context.l10n;
    final words = await showAdaptiveDialog<({String title, String description})>(
      context: context,
      builder: (_) => _PublishIdeaDialog(message: f.message),
    );
    if (words == null || !mounted) return;
    final done = await runGuarded(
      context,
      () => ref.read(backendProvider).publishFeedback(f.id, title: words.title, description: words.description),
    );
    if (done == null || !mounted) return;
    showSuccess(context, l10n.adminFeedbackPublished);
    ref.invalidate(_feedbackProvider);
  }

  /// Close the feedback loop (USER-WARMTH-PLAN §4.4): notify the person that what they asked for shipped.
  Future<void> _notifyShipped(FeedbackRow f) async {
    final msg = await showAdaptiveDialog<String>(
      context: context,
      builder: (_) => _NotifyShippedDialog(originalMessage: f.message),
    );
    if (msg == null || !mounted) return;
    final done = await runGuarded(
      context,
      () => ref.read(backendProvider).notifyFeedbackShipped(f.id, message: msg),
    );
    if (done == null || !mounted) return;
    showSuccess(context, 'Requester notified that it shipped');
    ref.invalidate(_feedbackProvider);
  }

  String _meta(FeedbackRow f) => [
    f.userEmail ?? context.l10n.adminTicketsNoEmail,
    ?f.orgName,
    ?f.plan,
    ?f.platform,
    ?f.appVersion,
    if (!f.contactOk) context.l10n.adminFeedbackNoContact,
  ].join(' · ');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final value = ref.watch(_feedbackProvider(_key));
    if (value.hasValue) _lastPage = value.value;
    final page = value.value ?? _lastPage;
    final t = _typed.trim().toLowerCase();
    final items = page == null
        ? null
        : [
            for (final f in page.items)
              if (t.isEmpty || f.message.toLowerCase().contains(t) || (f.userEmail ?? '').toLowerCase().contains(t)) f,
          ];
    // The server counts every item matching the search; an older server sends only the page.
    final c = page?.counts;
    final counts = <String, int>{
      if (c != null) ...{'new': c.new_, 'read': c.read, 'done': c.done, 'all': c.all} else if (items != null) _status: items.length,
    };
    final total = page?.total;
    return Column(
      key: const Key('adminFeedback'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.adminFeedback, count: total == null ? null : '$total'),
        AdminListToolbar(
          search: AdminSearchField(key: const Key('feedbackSearch'), controller: _search, hint: l10n.adminFeedbackSearch, onChanged: _onSearch),
          filters: AdminFilterChips<String>(
            values: _FeedbackSection.statuses,
            labels: {for (final s in _FeedbackSection.statuses) s: _statusLabel(s)},
            counts: counts,
            selected: _status,
            onSelected: (v) => setState(() {
              _status = v;
              _limit = _supportPageSize;
            }),
          ),
        ),
        if (value.hasError && items == null)
          AdminEmptyCard(icon: LucideIcons.triangleAlert, message: errorText(context, value.error!))
        else if (items == null)
          const SkeletonGroupedCard(count: 3, row: SkeletonRow(trailing: SkeletonTrailing.meta))
        else if (items.isEmpty && _typed.trim().isEmpty)
          AdminEmptyCard(icon: LucideIcons.inbox, message: l10n.adminFeedbackNone)
        else if (items.isEmpty)
          AdminEmptyCard(icon: LucideIcons.searchX, message: l10n.adminFeedbackNoMatch)
        else ...[
          if (adminShowingSummary(items.length, total) case final summary?)
            Padding(padding: const EdgeInsets.only(bottom: AppSpace.xs), child: Text(summary, style: context.textTheme.bodySmall)),
          _list(items),
          if (page?.hasMore == true)
            AdminMoreButton(key: const Key('feedbackLoadMore'), onPressed: () => setState(() => _limit += _supportPageSize)),
        ],
      ],
    );
  }

  Widget _list(List<FeedbackRow> items) {
    final l10n = context.l10n;
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    Widget status(FeedbackRow f) => switch (f.status) {
      FeedbackStatus.new_ => AdminStatusPill(l10n.adminFeedbackNew, tone: AdminTone.info),
      FeedbackStatus.read => AdminStatusPill(l10n.adminFeedbackRead, tone: AdminTone.neutral),
      FeedbackStatus.done => AdminStatusPill(l10n.adminFeedbackDone, tone: AdminTone.positive),
    };
    String oneLine(String m) => m.replaceAll(RegExp(r'\s+'), ' ').trim();
    return AdminDataList<FeedbackRow>(
      items: items,
      itemKey: (f) => Key('feedback-${f.id}'),
      leading: (c, f) => Icon(feedbackKindIcon(f.kind), size: 18),
      title: (f) => oneLine(f.message),
      subtitle: (c, f) => [feedbackKindLabel(c, f.kind), _meta(f)].join(' · '),
      badges: (c, f) => [
        status(f),
        if (f.ideasPostUrl != null) AdminStatusPill(l10n.adminFeedbackOnBoard, tone: AdminTone.positive),
        if (f.shippedNotifiedAt != null) const AdminStatusPill('Notified', tone: AdminTone.positive),
        Padding(padding: const EdgeInsets.only(top: 2), child: TimeAgo(f.createdAt, style: muted)),
      ],
      onTap: _open,
      trailing: (c, f) => AdminActionsMenu(
        key: Key('feedbackMenu-${f.id}'),
        actions: [
          for (final (s, label, icon) in [
            (FeedbackStatus.new_, l10n.adminFeedbackMarkNew, LucideIcons.circleDot),
            (FeedbackStatus.read, l10n.adminFeedbackMarkRead, LucideIcons.eye),
            (FeedbackStatus.done, l10n.adminFeedbackMarkDone, LucideIcons.check),
          ])
            if (f.status != s)
              AdminMenuAction(
                key: Key('feedbackSet-${s.value}-${f.id}'),
                label: label,
                icon: icon,
                onSelected: () => _set(f, s),
              ),
          if (f.ideasPostUrl case final String url)
            AdminMenuAction(
              key: Key('feedbackOpenIdea-${f.id}'),
              label: l10n.adminFeedbackOpenIdea,
              icon: LucideIcons.externalLink,
              onSelected: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
            )
          else
            AdminMenuAction(
              key: Key('feedbackPublish-${f.id}'),
              label: l10n.adminFeedbackPublish,
              icon: LucideIcons.lightbulb,
              onSelected: () => _publish(f),
            ),
          if (f.contactOk && f.shippedNotifiedAt == null)
            AdminMenuAction(
              key: Key('feedbackNotifyShipped-${f.id}'),
              label: 'Notify requester it shipped',
              icon: LucideIcons.send,
              onSelected: () => _notifyShipped(f),
            ),
        ],
      ),
      columns: [
        AdminColumn(
          label: l10n.adminFeedbackColMessage,
          flex: 5,
          cell: (c, f) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(oneLine(f.message), maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text([feedbackKindLabel(c, f.kind), ?f.platform, ?f.appVersion].join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis, style: muted),
            ],
          ),
        ),
        AdminColumn(
          label: l10n.adminFeedbackColFrom,
          flex: 3,
          cell: (c, f) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(f.userEmail ?? l10n.adminTicketsNoEmail, maxLines: 1, overflow: TextOverflow.ellipsis),
              Text([?f.orgName, ?f.plan, if (!f.contactOk) l10n.adminFeedbackNoContact].join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis, style: muted),
            ],
          ),
        ),
        AdminColumn(label: l10n.adminFeedbackColStatus, flex: 2, cell: (c, f) => status(f)),
        AdminColumn(label: l10n.adminFeedbackColSent, flex: 2, cell: (c, f) => TimeAgo(f.createdAt, style: muted)),
      ],
    );
  }
}

/// The owner rewords feedback as an idea anyone can read before it goes on the ideas board.
class _PublishIdeaDialog extends StatefulWidget {
  const _PublishIdeaDialog({required this.message});
  final String message;

  @override
  State<_PublishIdeaDialog> createState() => _PublishIdeaDialogState();
}

class _PublishIdeaDialogState extends State<_PublishIdeaDialog> {
  late final _title = TextEditingController(text: _firstLine(widget.message));
  late final _text = TextEditingController(text: widget.message.trim());

  static String _firstLine(String m) {
    final one = m.replaceAll(RegExp(r'\s+'), ' ').trim();
    return one.length > 100 ? one.substring(0, 100) : one;
  }

  @override
  void initState() {
    super.initState();
    _title.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.adminFeedbackPublish),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.adminFeedbackPublishHelp),
              const SizedBox(height: AppSpace.md),
              TextField(
                key: const Key('feedbackPublishTitle'),
                controller: _title,
                maxLength: 100,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(labelText: l10n.adminFeedbackPublishTitleLabel),
              ),
              TextField(
                key: const Key('feedbackPublishText'),
                controller: _text,
                minLines: 3,
                maxLines: 8,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(labelText: l10n.adminFeedbackPublishTextLabel, alignLabelWithHint: true),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(
          key: const Key('feedbackPublishGo'),
          onPressed: _title.text.trim().length < 3
              ? null
              : () => Navigator.pop(context, (title: _title.text.trim(), description: _text.text.trim())),
          child: Text(l10n.adminFeedbackPublish),
        ),
      ],
    );
  }
}

/// The website helper's day: on or off, messages and spend against the budget, paused addresses,
/// and the questions it couldn't answer.
class _SupportWebCard extends StatelessWidget {
  const _SupportWebCard({required this.stats});
  final SupportWebStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final w = stats;
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    String usd(num v) => formatUsd(v, l10n.localeName);
    final budget = w.dailyBudgetUsd;
    return AppCard(
      key: const Key('supportWebCard'),
      padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.md, AppSpace.md, AppSpace.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.lifeBuoy, size: 16, color: scheme.onSurfaceVariant),
              const SizedBox(width: AppSpace.xs),
              Expanded(child: Text(l10n.supportWebTitle, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))),
              AdminStatusPill(w.on_ ? l10n.supportWebOn : l10n.supportWebOff, tone: w.on_ ? AdminTone.positive : AdminTone.neutral),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          AdminStatStrip(
            maxColumns: 3,
            stats: [
              AdminStat(label: l10n.adminSupportWebMessages, value: '${w.messagesToday}'),
              AdminStat(label: l10n.adminSupportWebSpent, value: usd(w.usdToday)),
              AdminStat(
                label: l10n.adminSupportWebPausedStat,
                value: '${w.pausedAddresses}',
                tone: w.pausedAddresses > 0 ? AdminTone.warning : null,
              ),
            ],
          ),
          if (budget > 0)
            AdminMeter(fraction: w.usdToday / budget, start: l10n.adminSupportWebBudget(usd(w.usdToday), usd(budget))),
          if (w.gaps.isNotEmpty)
            Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                key: const Key('supportWebGaps'),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: AppSpace.sm),
                title: Text(l10n.supportWebGaps(w.gaps.length), style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                children: [
                  for (final g in w.gaps)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(LucideIcons.messageCircleQuestion, size: 15, color: scheme.onSurfaceVariant),
                          ),
                          const SizedBox(width: AppSpace.xs),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(g.question, style: context.textTheme.bodyMedium),
                                Wrap(
                                  spacing: AppSpace.sm,
                                  children: [
                                    if (g.page case final String page) Text(page, style: muted),
                                    TimeAgo(g.createdAt, style: muted),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            )
          else
            const SizedBox(height: AppSpace.sm),
        ],
      ),
    );
  }
}

/// Dialog for an owner to send a warm "we built what you asked for" notification
/// (USER-WARMTH-PLAN §4.4).
class _NotifyShippedDialog extends StatefulWidget {
  const _NotifyShippedDialog({required this.originalMessage});
  final String originalMessage;

  @override
  State<_NotifyShippedDialog> createState() => _NotifyShippedDialogState();
}

class _NotifyShippedDialogState extends State<_NotifyShippedDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final excerpt = widget.originalMessage.replaceAll(RegExp(r'\s+'), ' ').trim();
    final short = excerpt.length > 80 ? '${excerpt.substring(0, 80)}…' : excerpt;
    _controller = TextEditingController(
      text: 'Remember when you asked for "$short"? It\'s live today — thank you for helping shape Casama.',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = _controller.text.trim();
    return AlertDialog(
      title: const Text('Notify requester it shipped'),
      content: SizedBox(
        width: 440,
        child: TextField(
          key: const Key('feedbackNotifyShippedText'),
          controller: _controller,
          maxLines: 4,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: 'Message to send',
            border: OutlineInputBorder(),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          key: const Key('feedbackNotifyShippedSend'),
          onPressed: text.length >= 3 ? () => Navigator.pop(context, text) : null,
          child: const Text('Send notification'),
        ),
      ],
    );
  }
}
