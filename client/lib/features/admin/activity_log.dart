import 'dart:async';
import 'dart:convert';

import 'package:casama_sdk/casama_sdk.dart'
    show AdminAuditEntry, AdminAuditList;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/providers.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import 'ui/admin_ui.dart';

/// One query of the owner action log (ADMIN-VISIBILITY-PLAN §4.5).
typedef AdminAuditKey = ({
  String? query,
  String? kind,
  String? outcome,
  String? targetType,
  String? targetId,
  int limit,
});

final adminAuditProvider = FutureProvider.autoDispose
    .family<AdminAuditList, AdminAuditKey>(
      (ref, k) => ref
          .watch(backendProvider)
          .adminAuditLog(
            query: k.query,
            kind: k.kind,
            outcome: k.outcome,
            targetType: k.targetType,
            targetId: k.targetId,
            limit: k.limit,
          ),
    );

const AdminAuditKey _recentKey = (
  query: null,
  kind: null,
  outcome: null,
  targetType: null,
  targetId: null,
  limit: 5,
);

bool _done(AdminAuditEntry e) => e.status >= 200 && e.status < 300;

/// Admin → Security's Activity log card: the latest five entries and a way into the whole list.
List<Widget> adminActivitySection(BuildContext context, WidgetRef ref) {
  final value = ref.watch(adminAuditProvider(_recentKey));
  final page = value.value;
  return [
    SectionHeader(
      title: 'Activity log',
      count: page != null && page.total > 0 ? '${page.total}' : null,
    ),
    if (page != null)
      GroupedCard(
        children: [
          if (page.items.isEmpty)
            const GroupedTile(
              icon: LucideIcons.history,
              title: 'Nothing yet',
              subtitle: 'Changes made in the admin console, console sign-ins and admin checks show here.',
            ),
          for (final e in page.items)
            AdminAuditRow(key: ValueKey('adminAudit-${e.id}'), entry: e),
          GroupedTile(
            key: const Key('adminAuditAll'),
            icon: LucideIcons.listFilter,
            title: 'See all activity',
            subtitle: 'Search, filter and export as CSV',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const AdminActivityLogScreen(),
              ),
            ),
          ),
        ],
      )
    else if (value.hasError)
      AdminEmptyCard(
        icon: LucideIcons.circleAlert,
        message: errorText(context, value.error!),
        action: TextButton(
          onPressed: () => ref.invalidate(adminAuditProvider(_recentKey)),
          child: Text(context.l10n.retry),
        ),
      )
    else
      const SkeletonList(count: 2),
    const SizedBox(height: AppSpace.lg),
  ];
}

enum _AuditFilter { all, owner, agent, refused }

const _filterLabels = {
  _AuditFilter.all: 'All',
  _AuditFilter.owner: 'Owner',
  _AuditFilter.agent: 'Agent',
  _AuditFilter.refused: 'Refused',
};

/// The whole log: search, owner/agent/refused filters with counts over every match, paging with
/// "Showing X of Y" and Load more, and CSV export of the same filters.
class AdminActivityLogScreen extends ConsumerStatefulWidget {
  const AdminActivityLogScreen({super.key});

  @override
  ConsumerState<AdminActivityLogScreen> createState() =>
      _AdminActivityLogScreenState();
}

class _AdminActivityLogScreenState
    extends ConsumerState<AdminActivityLogScreen> {
  static const _pageSize = 50;
  var _query = '';
  var _filter = _AuditFilter.all;
  var _limit = _pageSize;
  var _exporting = false;
  Timer? _debounce;
  AdminAuditList? _last;

  AdminAuditKey get _key => (
    query: _query.isEmpty ? null : _query,
    kind: switch (_filter) {
      _AuditFilter.owner => 'owner',
      _AuditFilter.agent => 'agent',
      _ => null,
    },
    outcome: _filter == _AuditFilter.refused ? 'refused' : null,
    targetType: null,
    targetId: null,
    limit: _limit,
  );

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _search(String v) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _query = v.trim();
          _limit = _pageSize;
        });
      }
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(adminAuditProvider(_key));
    await ref
        .read(adminAuditProvider(_key).future)
        .then<void>((_) {}, onError: (_) {});
  }

  Future<void> _export() async {
    setState(() => _exporting = true);
    final origin = shareOrigin(context);
    final k = _key;
    final csv = await runGuarded(
      context,
      () => ref
          .read(backendProvider)
          .adminAuditLogCsv(query: k.query, kind: k.kind, outcome: k.outcome),
    );
    if (mounted) setState(() => _exporting = false);
    if (csv == null) return;
    final day = DateTime.now().toIso8601String().substring(0, 10);
    final name = 'casama-admin-activity-$day.csv';
    await shareFiles(
      [XFile.fromData(utf8.encode(csv), name: name, mimeType: 'text/csv')],
      names: [name],
      origin: origin,
    );
  }

  @override
  Widget build(BuildContext context) {
    final value = ref.watch(adminAuditProvider(_key));
    if (value.hasValue) _last = value.value;
    // Keep the previous page on screen while the next one (or a new filter) loads.
    final page = value.value ?? (value.isLoading ? _last : null);
    final counts = page?.counts;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity log'),
        actions: [
          IconButton(
            key: const Key('adminAuditExport'),
            tooltip: 'Export CSV',
            onPressed: _exporting ? null : _export,
            icon: _exporting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(LucideIcons.sheet),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(AppSpace.md),
          children: [
            AdminListToolbar(
              search: AdminSearchField(
                key: const Key('adminAuditSearch'),
                hint: 'Search actions, people, targets',
                onChanged: _search,
              ),
              filters: AdminFilterChips<_AuditFilter>(
                values: _AuditFilter.values,
                labels: _filterLabels,
                selected: _filter,
                counts: counts == null
                    ? null
                    : {
                        _AuditFilter.owner: counts.owner,
                        _AuditFilter.agent: counts.agent,
                        _AuditFilter.refused: counts.refused,
                      },
                onSelected: (f) => setState(() {
                  _filter = f;
                  _limit = _pageSize;
                }),
              ),
            ),
            if (page == null && value.hasError)
              AdminEmptyCard(
                icon: LucideIcons.circleAlert,
                message: errorText(context, value.error!),
                action: TextButton(
                  onPressed: () => ref.invalidate(adminAuditProvider(_key)),
                  child: Text(context.l10n.retry),
                ),
              )
            else if (page == null)
              const SkeletonList(count: 6)
            else if (page.items.isEmpty)
              const AdminEmptyCard(
                icon: LucideIcons.history,
                message: 'No activity matches.',
              )
            else ...[
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.xs),
                child: Text(
                  'Showing ${page.items.length} of ${page.total}',
                  key: const Key('adminAuditShowing'),
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              GroupedCard(
                children: [
                  for (final e in page.items)
                    AdminAuditRow(
                      key: ValueKey('adminAudit-${e.id}'),
                      entry: e,
                    ),
                ],
              ),
              if (page.hasMore)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpace.sm),
                  child: Center(
                    child: TextButton(
                      key: const Key('adminAuditMore'),
                      onPressed: value.isLoading
                          ? null
                          : () => setState(() => _limit += _pageSize),
                      child: Text(value.isLoading ? 'Loading…' : 'Load more'),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "History" on a user's or workspace's page: admin actions that targeted them.
class AdminTargetHistory extends ConsumerStatefulWidget {
  const AdminTargetHistory({
    super.key,
    required this.targetType,
    required this.targetId,
  });

  /// `user` or `org`.
  final String targetType;
  final String targetId;

  @override
  ConsumerState<AdminTargetHistory> createState() => _AdminTargetHistoryState();
}

class _AdminTargetHistoryState extends ConsumerState<AdminTargetHistory> {
  static const _pageSize = 10;
  var _limit = _pageSize;
  AdminAuditList? _last;

  @override
  Widget build(BuildContext context) {
    final AdminAuditKey key = (
      query: null,
      kind: null,
      outcome: null,
      targetType: widget.targetType,
      targetId: widget.targetId,
      limit: _limit,
    );
    final value = ref.watch(adminAuditProvider(key));
    if (value.hasValue) _last = value.value;
    final page = value.value ?? (value.isLoading ? _last : null);
    if (page == null || page.items.isEmpty) return const SizedBox.shrink();
    return Column(
      key: Key('adminHistory-${widget.targetType}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'History', count: '${page.total}'),
        GroupedCard(
          children: [
            for (final e in page.items)
              AdminAuditRow(
                key: ValueKey('adminHistory-${e.id}'),
                entry: e,
                showTarget: false,
              ),
            if (page.hasMore)
              GroupedTile(
                key: const Key('adminHistoryMore'),
                icon: LucideIcons.chevronDown,
                title: 'Show more (${page.items.length} of ${page.total})',
                onTap: value.isLoading
                    ? null
                    : () => setState(() => _limit += _pageSize),
              ),
          ],
        ),
      ],
    );
  }
}

/// One entry: what happened, by whom, on what, when; tap for the redacted details.
class AdminAuditRow extends StatelessWidget {
  const AdminAuditRow({super.key, required this.entry, this.showTarget = true});
  final AdminAuditEntry entry;
  final bool showTarget;

  String _short(String id) => id.length > 12 ? '${id.substring(0, 8)}…' : id;

  void _open(BuildContext context) {
    final e = entry;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.md,
            0,
            AppSpace.md,
            AppSpace.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.summary, style: context.textTheme.titleMedium),
              const SizedBox(height: AppSpace.sm),
              for (final (label, v) in [
                ('When', e.at.toLocal().toString().substring(0, 19)),
                ('Who', e.actorEmail ?? e.actorId ?? '—'),
                ('Kind', e.kind),
                (
                  'Result',
                  _done(e) ? 'Done (${e.status})' : 'Refused (${e.status})',
                ),
                ('Operation', e.operation),
                ('Request', '${e.method} ${e.route}'),
                if (e.targetType != null)
                  ('Target', '${e.targetType} ${e.targetId ?? ''}'),
                if (e.ipCountry != null) ('Country', e.ipCountry!),
                if (e.userAgent != null) ('App', e.userAgent!),
                if (e.details.isNotEmpty)
                  (
                    'Details',
                    const JsonEncoder.withIndent('  ').convert(e.details),
                  ),
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpace.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      SelectableText(v, style: context.textTheme.bodyMedium),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final e = entry;
    final ok = _done(e);
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final who = [
      e.actorEmail ?? (e.actorId == null ? null : _short(e.actorId!)),
      if (e.kind == 'agent') 'agent',
      if (showTarget && e.targetType != null)
        '${e.targetType}${e.targetId == null ? '' : ' ${_short(e.targetId!)}'}',
      ?e.ipCountry,
    ].whereType<String>().join(' · ');
    return InkWell(
      onTap: () => _open(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.md,
          vertical: AppSpace.xs,
        ),
        child: Row(
          children: [
            Icon(
              !ok
                  ? LucideIcons.shieldX
                  : e.kind == 'agent'
                  ? LucideIcons.bot
                  : e.operation == 'consoleSignIn'
                  ? LucideIcons.logIn
                  : LucideIcons.userCog,
              size: 18,
              color: ok
                  ? context.colorScheme.primary
                  : context.colorScheme.error,
            ),
            const SizedBox(width: AppSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(e.summary, style: context.textTheme.bodyMedium),
                  if (who.isNotEmpty) Text(who, style: muted),
                ],
              ),
            ),
            const SizedBox(width: AppSpace.xs),
            TimeAgo(e.at, style: muted),
          ],
        ),
      ),
    );
  }
}
