import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/date_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import 'admin_nav.dart';
import 'admin_search.dart';
import 'growth_tab.dart' show adminGrowthProvider;
import 'inactivity_card.dart';
import 'live_users_card.dart' show adminLiveOnlineProvider;
import 'ui/admin_ui.dart';
import 'workspaces_tab.dart' show AdminDetailSheet, AdminIdRow, AdminPeopleSkeleton;

typedef AdminUsersQuery = ({
  String query,
  int limit,
  String filter,
  String sort,
  String? platform,
  String? source,
  String? country,
  DateTime? joinedFrom,
  DateTime? joinedTo,
  bool excludeTeam,
});

final adminUsersProvider = FutureProvider<List<AdminUser>>((r) => r.watch(backendProvider).adminUsers());
final adminUsersPageProvider = FutureProvider.autoDispose.family<AdminUserList, AdminUsersQuery>(
  (r, q) => r.watch(backendProvider).adminUsersPage(
    query: q.query,
    limit: q.limit,
    filter: q.filter,
    sort: q.sort,
    platform: q.platform,
    source: q.source,
    country: q.country,
    joinedFrom: q.joinedFrom,
    joinedTo: q.joinedTo,
    excludeTeam: q.excludeTeam,
  ),
);

enum _UserFilter {
  all('all'),
  active('active'),
  resting('resting'),
  removalSoon('removal_soon'),
  kept('kept'),
  paid('paid'),
  trial('trial'),
  free('free'),
  team('team'),
  active7d('active_7d'),
  cameBack('came_back');

  const _UserFilter(this.api);
  final String api;

  static const inactivity = [all, active, resting, removalSoon, kept];
  static const plan = [paid, trial, free, team, active7d, cameBack];
}

enum _UserSort {
  lastActive('last_active'),
  newest('newest'),
  email('email'),
  workspaces('workspaces'),
  cost30d('cost_30d'),
  messages30d('messages_30d');

  const _UserSort(this.api);
  final String api;
}

String _email(AdminUser u) => (u.email == null || u.email!.isEmpty) ? u.id : u.email!;

DateTime? _seen(AdminUser u) => u.lastActiveAt ?? u.lastSignInAt;

bool _kept(AdminUser u) => u.keep == true;

bool _resting(AdminUser u) =>
    u.inactivityState == AdminUserInactivityStateEnum.resting || u.inactivityState == AdminUserInactivityStateEnum.filesSoon;

bool _removalSoon(AdminUser u) =>
    u.inactivityState == AdminUserInactivityStateEnum.removalSoon || u.inactivityState == AdminUserInactivityStateEnum.removing;

bool _active(AdminUser u) => u.inactivityState == null || u.inactivityState == AdminUserInactivityStateEnum.active;

bool _matches(AdminUser u, _UserFilter f) => switch (f) {
  _UserFilter.all => true,
  _UserFilter.active => _active(u) && !_kept(u),
  _UserFilter.resting => _resting(u) && !_kept(u),
  _UserFilter.removalSoon => _removalSoon(u) && !_kept(u),
  _UserFilter.kept => _kept(u),
  _UserFilter.paid => u.paid == true,
  _UserFilter.trial => u.paid != true && u.trial == true,
  _UserFilter.free => u.paid != true && u.trial != true,
  _UserFilter.team => u.team == true,
  _UserFilter.active7d => u.lastActiveAt?.isAfter(DateTime.now().subtract(const Duration(days: 7))) ?? false,
  _UserFilter.cameBack =>
    (u.lastActiveAt?.isAfter(DateTime.now().subtract(const Duration(days: 7))) ?? false) &&
        u.createdAt.isBefore(DateTime.now().subtract(const Duration(days: 7))),
};

/// "Plus", "Plus (trial)", "Free": the person's plan for the list.
String _planLabel(AdminUser u) {
  final code = u.planCode;
  if (u.paid == true) return code == null ? 'Paid' : _titleCase(code);
  if (u.trial == true) return '${code == null ? 'Plan' : _titleCase(code)} (trial)';
  return 'Free';
}

String _titleCase(String code) =>
    code.split('_').map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');

/// "iOS 1.2.3", "Android", "Web": first-touch platform and the version they first opened.
String? _platformLabel(AdminUser u) {
  final p = u.platform;
  if (p == null || p.isEmpty) return null;
  final name = switch (p) {
    'ios' => 'iOS',
    'macos' => 'macOS',
    'android' => 'Android',
    'web' => 'Web',
    'windows' => 'Windows',
    'linux' => 'Linux',
    _ => _titleCase(p),
  };
  final v = u.appVersion;
  return v == null || v.isEmpty ? name : '$name $v';
}

Widget _planPill(AdminUser u) => AdminStatusPill(
  _planLabel(u),
  tone: u.paid == true ? AdminTone.positive : (u.trial == true ? AdminTone.info : AdminTone.neutral),
  icon: u.paid == true ? LucideIcons.creditCard : null,
);

/// Where the account is in the inactive-account steps (docs/INACTIVE-ACCOUNTS-PLAN.md); a kept
/// account is never rested or removed, so Kept wins.
Widget _statusPill(BuildContext context, AdminUser u) {
  final l10n = context.l10n;
  if (_kept(u)) return AdminStatusPill(l10n.inactivityKept, tone: AdminTone.info, icon: LucideIcons.shieldCheck);
  return switch (u.inactivityState) {
    AdminUserInactivityStateEnum.resting => AdminStatusPill(l10n.inactivityStateResting, tone: AdminTone.neutral, icon: LucideIcons.moon),
    AdminUserInactivityStateEnum.filesSoon => AdminStatusPill(l10n.inactivityStateFilesSoon, tone: AdminTone.warning, icon: LucideIcons.fileX),
    AdminUserInactivityStateEnum.removalSoon => AdminStatusPill(l10n.inactivityStateRemovalSoon, tone: AdminTone.negative, icon: LucideIcons.triangleAlert),
    AdminUserInactivityStateEnum.removing => AdminStatusPill(l10n.inactivityStateRemoving, tone: AdminTone.negative, icon: LucideIcons.trash2),
    _ => AdminStatusPill(l10n.adminUsersActive, tone: AdminTone.positive),
  };
}

/// Left out of Growth's numbers (D-530).
Widget _teamPill(BuildContext context) =>
    AdminStatusPill(context.l10n.adminUsersTeam, tone: AdminTone.neutral, icon: LucideIcons.badgeCheck);

class UsersTab extends ConsumerStatefulWidget {
  const UsersTab({super.key});

  @override
  ConsumerState<UsersTab> createState() => _UsersTabState();
}

class _UsersTabState extends ConsumerState<UsersTab> {
  static const _pageSize = 50;
  static const _viewId = 'users';
  final _searchController = TextEditingController();
  Timer? _debounce;
  String _query = '';
  String _serverQuery = '';
  int _limit = _pageSize;
  _UserFilter _filter = _UserFilter.all;
  _UserSort _sort = _UserSort.lastActive;
  // Narrowing that applies to the whole list, counts included (ADMIN-VISIBILITY-PLAN §4 item 8).
  String? _platform;
  String? _source;
  String? _country;
  DateTime? _joinedFrom;
  DateTime? _joinedTo;
  bool _excludeTeam = false;
  // Set once the person changes something, so a saved view that loads late doesn't undo it.
  bool _touched = false;
  // The last page shown, kept on screen while a new filter, sort or page loads.
  AdminUserList? _lastPage;
  // Whether this server returns `counts`. An older one doesn't, so the filter stays on the loaded
  // rows there; sending it would leave every other chip counting only the filtered page.
  // Null until the first answer; the filter goes to the server unless an answer had no counts.
  bool? _serverCounts;

  // Filter and sort go to the server so they cover every account, not just the loaded rows.
  AdminUsersQuery get _pageKey => (
    query: _serverQuery,
    limit: _limit,
    filter: _serverCounts == false ? _UserFilter.all.api : _filter.api,
    sort: _sort.api,
    platform: _platform,
    source: _source,
    country: _country,
    joinedFrom: _joinedFrom,
    joinedTo: _joinedTo,
    excludeTeam: _excludeTeam,
  );

  bool get _narrowed =>
      _platform != null || _source != null || _country != null || _joinedFrom != null || _joinedTo != null || _excludeTeam;

  @override
  void initState() {
    super.initState();
    // A jump from another section (the people behind a number) wins over the saved view.
    final jump = ref.read(adminUsersJumpProvider);
    if (jump != null) {
      _applyJump(jump);
      Future.microtask(() {
        if (mounted) ref.read(adminUsersJumpProvider.notifier).set(null);
      });
      _save();
      return;
    }
    final views = ref.read(adminSavedViewsProvider);
    final saved = views.peek(_viewId);
    if (saved != null) {
      _applySaved(saved);
    } else {
      views.load(_viewId).then((v) {
        if (v != null && mounted && !_touched) setState(() => _applySaved(v));
      });
    }
  }

  void _applyJump(AdminUsersView v) {
    _filter = _UserFilter.values.firstWhere((f) => f.api == v.filter, orElse: () => _UserFilter.all);
    _sort = _UserSort.values.firstWhere((s) => s.api == v.sort, orElse: () => _UserSort.lastActive);
    _platform = v.platform;
    _source = v.source;
    _country = v.country;
    _joinedFrom = v.joinedFrom;
    _joinedTo = v.joinedTo;
    _excludeTeam = v.excludeTeam;
    _setSearch(v.query ?? '');
  }

  void _applySaved(Map<String, Object?> v) {
    _filter = _UserFilter.values.firstWhere((f) => f.api == v['filter'], orElse: () => _UserFilter.all);
    _sort = _UserSort.values.firstWhere((s) => s.api == v['sort'], orElse: () => _UserSort.lastActive);
    String? str(String k) => v[k] is String && (v[k] as String).isNotEmpty ? v[k] as String : null;
    _platform = str('platform');
    _source = str('source');
    _country = str('country');
    _joinedFrom = DateTime.tryParse(str('joined_from') ?? '');
    _joinedTo = DateTime.tryParse(str('joined_to') ?? '');
    _excludeTeam = v['exclude_team'] == true;
    _setSearch(str('query') ?? '');
  }

  void _setSearch(String q) {
    _searchController.text = q;
    _query = q;
    _serverQuery = q.trim();
  }

  /// Keeps the view (search, filter, sort, narrowing) for the next visit and the next launch.
  void _save() => ref.read(adminSavedViewsProvider).save(_viewId, {
    'query': _serverQuery,
    'filter': _filter.api,
    'sort': _sort.api,
    'platform': _platform,
    'source': _source,
    'country': _country,
    'joined_from': _joinedFrom?.toIso8601String(),
    'joined_to': _joinedTo?.toIso8601String(),
    'exclude_team': _excludeTeam,
  });

  /// Changes the view: back to the first page, remembered.
  void _change(VoidCallback fn) {
    setState(() {
      fn();
      _touched = true;
      _limit = _pageSize;
    });
    _save();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String v) {
    setState(() {
      _query = v;
      _touched = true;
    });
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 280), () {
      if (!mounted) return;
      _change(() => _serverQuery = v.trim());
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(adminUsersProvider);
    ref.invalidate(adminUsersPageProvider(_pageKey));
    await ref.read(adminUsersPageProvider(_pageKey).future).then<void>((_) {}, onError: (_) {});
  }

  /// Every account matching the view, from the server (not just the loaded rows), as CSV rows.
  Future<(List<String>, List<List<Object?>>)> _exportRows() async {
    final backend = ref.read(backendProvider);
    final all = <AdminUser>[];
    const chunk = 5000;
    while (true) {
      final page = await backend.adminUsersPage(
        query: _serverQuery,
        filter: _filter.api,
        sort: _sort.api,
        limit: chunk,
        offset: all.length,
        platform: _platform,
        source: _source,
        country: _country,
        joinedFrom: _joinedFrom,
        joinedTo: _joinedTo,
        excludeTeam: _excludeTeam,
      );
      all.addAll(page.items);
      if (page.hasMore != true || page.items.isEmpty) break;
    }
    return (
      const [
        'id',
        'email',
        'joined',
        'last_active',
        'last_sign_in',
        'workspaces',
        'plan',
        'plan_status',
        'paid',
        'trial',
        'team',
        'kept',
        'state',
        'platform',
        'app_version',
        'source',
        'country',
        'cost_30d_usd',
        'messages_30d',
      ],
      [
        for (final u in all)
          [
            u.id,
            u.email,
            u.createdAt,
            u.lastActiveAt,
            u.lastSignInAt,
            u.orgs,
            u.planCode,
            u.planStatus,
            u.paid,
            u.trial,
            u.team,
            u.keep,
            u.inactivityState?.value,
            u.platform,
            u.appVersion,
            u.source_,
            u.country,
            u.cost30dUsd,
            u.messages30d,
          ],
      ],
    );
  }

  Future<void> _setKeep(AdminUser u, bool keep) async {
    final l10n = context.l10n;
    final email = _email(u);
    final ok = await adminConfirm(
      context,
      title: keep ? l10n.adminUsersKeepQuestion(email) : l10n.adminUsersStopKeepingQuestion(email),
      message: keep ? l10n.keepAccountHelp : l10n.adminUsersStopKeepingHelp,
      confirmLabel: keep ? l10n.keepAccount : l10n.adminUsersStopKeeping,
      confirmKey: const Key('confirmKeepUser'),
    );
    if (!ok || !mounted) return;
    final done = await runGuarded(context, () => ref.read(backendProvider).setUserKeep(u.id, keep));
    if (!mounted) return;
    if (done != null) showSuccess(context, keep ? l10n.adminUsersKeptDone(email) : l10n.adminUsersUnkeptDone(email));
    ref.invalidate(adminUsersProvider);
    ref.invalidate(adminUsersPageProvider);
  }

  /// Team accounts are left out of Growth (D-530); an owner always is, so it has no switch.
  Future<void> _setTeam(AdminUser u, bool team) async {
    final l10n = context.l10n;
    final done = await runGuarded(context, () => ref.read(backendProvider).setUserTeam(u.id, team));
    if (!mounted) return;
    if (done != null) showSuccess(context, team ? l10n.adminUsersTeamDone(_email(u)) : l10n.adminUsersCustomerDone(_email(u)));
    ref.invalidate(adminUsersProvider);
    ref.invalidate(adminUsersPageProvider);
    ref.invalidate(adminGrowthProvider);
    ref.invalidate(adminLiveOnlineProvider);
  }

  List<AdminMenuAction> _actions(AdminUser u) {
    final l10n = context.l10n;
    // An older server sends no keep flag: nothing to change.
    if (u.keep == null) return const [];
    return [
      if (u.team != null && u.owner != true)
        u.team!
            ? AdminMenuAction(key: Key('teamUser-${u.id}'), label: l10n.adminUsersCountAsCustomer, icon: LucideIcons.userCheck, onSelected: () => _setTeam(u, false))
            : AdminMenuAction(key: Key('teamUser-${u.id}'), label: l10n.adminUsersCountAsTeam, icon: LucideIcons.badgeCheck, onSelected: () => _setTeam(u, true)),
      if (u.keep!)
        AdminMenuAction(key: Key('keepUser-${u.id}'), label: l10n.adminUsersStopKeeping, icon: LucideIcons.shieldOff, onSelected: () => _setKeep(u, false))
      else
        AdminMenuAction(key: Key('keepUser-${u.id}'), label: l10n.keepAccount, icon: LucideIcons.shieldCheck, onSelected: () => _setKeep(u, true)),
    ];
  }

  Future<void> _open(AdminUser u) async {
    if (AdminNav.maybeOf(context)?.onOpenUser != null) {
      AdminNav.openUser(context, u.id, source: 'users_list');
      return;
    }
    final keep = await showAdaptiveSheet<bool>(context: context, builder: (_) => _UserSheet(user: u));
    if (keep == null || !mounted) return;
    await _setKeep(u, keep);
  }

  /// The rows to draw. The server already searched, filtered and sorted; only an older server
  /// (no counts) leaves filtering and sorting to the loaded rows. The typed search narrows at
  /// once while the server catches up.
  List<AdminUser> _visible(AdminUserList page) {
    final users = page.items;
    final q = _query.trim().toLowerCase();
    final local = page.counts == null;
    final list = [
      for (final u in users)
        if ((q.isEmpty || (u.email ?? '').toLowerCase().contains(q) || u.id.toLowerCase().contains(q)) && (!local || _matches(u, _filter))) u,
    ];
    if (!local) return list;
    int byEmail(AdminUser a, AdminUser b) => _email(a).toLowerCase().compareTo(_email(b).toLowerCase());
    list.sort((a, b) {
      final c = switch (_sort) {
        // Most recent first; never seen goes last.
        _UserSort.lastActive => (_seen(b) ?? DateTime(0)).compareTo(_seen(a) ?? DateTime(0)),
        _UserSort.newest => b.createdAt.compareTo(a.createdAt),
        _UserSort.workspaces => b.orgs.compareTo(a.orgs),
        _UserSort.cost30d => (b.cost30dUsd ?? 0).compareTo(a.cost30dUsd ?? 0),
        _UserSort.messages30d => (b.messages30d ?? 0).compareTo(a.messages30d ?? 0),
        _UserSort.email => 0,
      };
      return c != 0 ? c : byEmail(a, b);
    });
    return list;
  }

  Future<void> _pickJoined() async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(now.year, now.month, now.day),
      initialDateRange: _joinedFrom != null
          ? DateTimeRange(start: _joinedFrom!, end: (_joinedTo ?? now).subtract(const Duration(days: 1)).isBefore(_joinedFrom!) ? _joinedFrom! : (_joinedTo ?? now).subtract(const Duration(days: 1)))
          : null,
    );
    if (range == null || !mounted) return;
    _change(() {
      _joinedFrom = DateTime(range.start.year, range.start.month, range.start.day);
      // The end day counts in full.
      _joinedTo = DateTime(range.end.year, range.end.month, range.end.day).add(const Duration(days: 1));
    });
  }

  String _joinedLabel(BuildContext context) {
    final from = _joinedFrom;
    final to = _joinedTo;
    String d(DateTime t) => t.formattedDate(context);
    if (from != null && to != null) return 'Joined ${d(from)} – ${d(to.subtract(const Duration(days: 1)))}';
    if (from != null) return 'Joined since ${d(from)}';
    if (to != null) return 'Joined before ${d(to)}';
    return 'Joined';
  }

  /// A chip that picks one value from the server's facets ("Platform: iOS").
  Widget _facetChip({
    required String keyName,
    required String label,
    required String? value,
    required List<AdminUserListFacetsPlatformsInner> options,
    required ValueChanged<String?> onPick,
    String Function(String)? show,
  }) {
    final name = show ?? (String v) => v;
    return PopupMenuButton<String>(
      key: Key('adminUsersFacet-$keyName'),
      tooltip: label,
      onSelected: (v) => onPick(v.isEmpty ? null : v),
      itemBuilder: (_) => [
        PopupMenuItem(value: '', child: Text('Any ${label.toLowerCase()}')),
        for (final o in options) PopupMenuItem(value: o.key, child: Text('${name(o.key)}  ·  ${o.count}')),
      ],
      child: IgnorePointer(
        child: AdminChip(
          label: value == null ? label : '$label: ${name(value)}',
          selected: value != null,
          icon: LucideIcons.chevronDown,
          onTap: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final value = ref.watch(adminUsersPageProvider(_pageKey));
    if (value.hasValue) {
      _lastPage = value.value;
      final hasCounts = value.value!.counts != null;
      if (_serverCounts != hasCounts) {
        // Learn once whether this server counts; without counts the next fetch drops the filter.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _serverCounts = hasCounts);
        });
      }
    }
    return AsyncView<AdminUserList>(
      value: value.isLoading && _lastPage != null ? AsyncValue.data(_lastPage!) : value,
      onRetry: () => ref.invalidate(adminUsersPageProvider(_pageKey)),
      loading: const AdminPeopleSkeleton(),
      data: (page) {
        final users = page.items;
        final header = AdminSectionHeader(
          section: AdminSection.users,
          summary: page.total != null && page.total! > users.length
              ? 'Showing ${users.length} of ${page.total}'
              : null,
          onRefresh: _refresh,
          updatedAt: adminFetchedAt(page),
          actions: [AdminCsvAction(fileName: 'casama-users', load: _exportRows)],
        );
        if (users.isEmpty && _serverQuery.isEmpty && _filter == _UserFilter.all && !_narrowed) {
          return AdminSectionList(
            onRefresh: _refresh,
            children: [
              header,
              AdminEmptyCard(icon: LucideIcons.users, message: l10n.adminUsersNone),
              const SizedBox(height: AppSpace.md),
              const AdminAnchor(id: AdminAnchors.inactivity, child: InactivityCard()),
            ],
          );
        }
        // The server counts every matching account; only an older server leaves this to the
        // loaded rows, which undercounts until more are loaded.
        final c = page.counts;
        int local(_UserFilter f) => users.where((u) => _matches(u, f)).length;
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final weekAgo = now.subtract(const Duration(days: 7));
        final active7d = c?.active7d ?? local(_UserFilter.active7d);
        final counts = <_UserFilter, int>{
          _UserFilter.all: c?.all ?? users.length,
          _UserFilter.active: c?.active ?? local(_UserFilter.active),
          _UserFilter.resting: c?.resting ?? local(_UserFilter.resting),
          _UserFilter.removalSoon: c?.removalSoon ?? local(_UserFilter.removalSoon),
          _UserFilter.kept: c?.kept ?? local(_UserFilter.kept),
          _UserFilter.paid: c?.paid ?? local(_UserFilter.paid),
          _UserFilter.trial: c?.trial ?? local(_UserFilter.trial),
          _UserFilter.free: c?.free ?? local(_UserFilter.free),
          _UserFilter.team: c?.team ?? local(_UserFilter.team),
          _UserFilter.active7d: active7d,
          _UserFilter.cameBack: c?.cameBack ?? local(_UserFilter.cameBack),
        };
        final filterLabels = <_UserFilter, String>{
          _UserFilter.all: l10n.adminPeopleAll,
          _UserFilter.active: l10n.adminUsersActive,
          _UserFilter.resting: l10n.inactivityStateResting,
          _UserFilter.removalSoon: l10n.inactivityStateRemovalSoon,
          _UserFilter.kept: l10n.inactivityKept,
          _UserFilter.paid: 'Paid',
          _UserFilter.trial: 'Trial',
          _UserFilter.free: 'Free',
          _UserFilter.team: l10n.adminUsersTeam,
          _UserFilter.active7d: l10n.adminUsersActive7d,
          _UserFilter.cameBack: 'Came back',
        };
        final visible = _visible(page);
        final facets = page.facets;
        final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
        Widget lastSeen(BuildContext context, AdminUser u, {TextStyle? style}) {
          final at = _seen(u);
          if (at == null) return Text(l10n.adminUsersNever, style: style);
          return TimeAgo(at, style: style);
        }

        String cost(AdminUser u) => u.cost30dUsd == null ? '–' : formatUsd(u.cost30dUsd!, locale);

        return AdminSectionList(
          onRefresh: _refresh,
          children: [
            header,
            AdminStatStrip(
              stats: [
                AdminStat(
                  key: const Key('adminUsersCard-all'),
                  label: l10n.adminUsers,
                  value: '${page.counts?.all ?? page.total ?? users.length}',
                  icon: LucideIcons.users,
                  onTap: () => _change(() => _filter = _UserFilter.all),
                ),
                AdminStat(
                  key: const Key('adminUsersCard-active7d'),
                  label: l10n.adminUsersActive7d,
                  value: '$active7d',
                  icon: LucideIcons.activity,
                  onTap: () => _change(() => _filter = _UserFilter.active7d),
                ),
                if (c?.joinedToday != null)
                  AdminStat(
                    key: const Key('adminUsersCard-joinedToday'),
                    label: 'Joined today',
                    value: '${c!.joinedToday}',
                    icon: LucideIcons.userPlus,
                    tone: AdminTone.info,
                    onTap: () => _change(() {
                      _joinedFrom = today;
                      _joinedTo = null;
                    }),
                  ),
                if (c?.joined7d != null)
                  AdminStat(
                    key: const Key('adminUsersCard-joined7d'),
                    label: 'Joined in 7 days',
                    value: '${c!.joined7d}',
                    icon: LucideIcons.calendarPlus,
                    onTap: () => _change(() {
                      _joinedFrom = weekAgo;
                      _joinedTo = null;
                    }),
                  ),
                if (c?.paid != null)
                  AdminStat(
                    key: const Key('adminUsersCard-paid'),
                    label: 'Paid',
                    value: '${c!.paid}',
                    icon: LucideIcons.creditCard,
                    tone: c.paid! > 0 ? AdminTone.positive : null,
                    onTap: () => _change(() => _filter = _UserFilter.paid),
                  ),
                if (c?.cameBack != null)
                  AdminStat(
                    key: const Key('adminUsersCard-cameBack'),
                    label: 'Came back this week',
                    value: '${c!.cameBack}',
                    icon: LucideIcons.rotateCcw,
                    onTap: () => _change(() => _filter = _UserFilter.cameBack),
                  ),
                AdminStat(
                  label: l10n.inactivityStateResting,
                  value: '${counts[_UserFilter.resting]}',
                  icon: LucideIcons.moon,
                  onTap: () => _change(() => _filter = _UserFilter.resting),
                ),
                AdminStat(
                  label: l10n.inactivityKept,
                  value: '${counts[_UserFilter.kept]}',
                  icon: LucideIcons.shieldCheck,
                  onTap: () => _change(() => _filter = _UserFilter.kept),
                ),
              ],
            ),
            AdminListToolbar(
              search: AdminSearchField(
                key: const Key('adminUsersSearch'),
                controller: _searchController,
                hint: l10n.adminUsersSearch,
                onChanged: _onSearchChanged,
              ),
              filters: AdminFilterChips<_UserFilter>(
                values: _UserFilter.inactivity,
                labels: filterLabels,
                counts: counts,
                selected: _filter,
                onSelected: (f) => _change(() => _filter = f),
              ),
              sort: AdminSortMenu<_UserSort>(
                values: _UserSort.values,
                labels: {
                  _UserSort.lastActive: l10n.adminUsersSortLastActive,
                  _UserSort.newest: 'Newest',
                  _UserSort.email: l10n.adminUsersSortEmail,
                  _UserSort.workspaces: l10n.adminWorkspaces,
                  _UserSort.cost30d: 'Highest cost (30 days)',
                  _UserSort.messages30d: 'Most messages (30 days)',
                },
                selected: _sort,
                onSelected: (s) => _change(() => _sort = s),
              ),
            ),
            // Plan and activity filters, then narrowing that applies to every count above.
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpace.sm),
              child: Wrap(
                spacing: AppSpace.xs,
                runSpacing: AppSpace.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (c == null || c.paid != null)
                    AdminFilterChips<_UserFilter>(
                      key: const Key('adminUsersPlanFilters'),
                      values: _UserFilter.plan,
                      labels: filterLabels,
                      counts: counts,
                      selected: _filter,
                      onSelected: (f) => _change(() => _filter = _filter == f ? _UserFilter.all : f),
                    ),
                  if (facets != null) ...[
                    _facetChip(
                      keyName: 'platform',
                      label: 'Platform',
                      value: _platform,
                      options: facets.platforms,
                      onPick: (v) => _change(() => _platform = v),
                    ),
                    _facetChip(
                      keyName: 'source',
                      label: 'Source',
                      value: _source,
                      options: facets.sources,
                      onPick: (v) => _change(() => _source = v),
                    ),
                    _facetChip(
                      keyName: 'country',
                      label: 'Country',
                      value: _country,
                      options: facets.countries,
                      onPick: (v) => _change(() => _country = v),
                    ),
                  ],
                  if (c?.paid != null) ...[
                    AdminChip(
                      key: const Key('adminUsersJoined'),
                      label: _joinedLabel(context),
                      selected: _joinedFrom != null || _joinedTo != null,
                      icon: LucideIcons.calendarDays,
                      onTap: _pickJoined,
                    ),
                    AdminChip(
                      key: const Key('adminUsersCustomersOnly'),
                      label: 'Customers only',
                      selected: _excludeTeam,
                      icon: LucideIcons.userCheck,
                      onTap: () => _change(() => _excludeTeam = !_excludeTeam),
                    ),
                  ],
                  if (_narrowed)
                    TextButton.icon(
                      key: const Key('adminUsersClearNarrowing'),
                      onPressed: () => _change(() {
                        _platform = _source = _country = null;
                        _joinedFrom = _joinedTo = null;
                        _excludeTeam = false;
                      }),
                      icon: const Icon(LucideIcons.x, size: 16),
                      label: const Text('Clear'),
                    ),
                ],
              ),
            ),
            if (visible.isEmpty)
              AdminEmptyCard(icon: LucideIcons.searchX, message: l10n.adminUsersNoMatch)
            else
              AdminDataList<AdminUser>(
                key: const Key('adminUsersList'),
                items: visible,
                itemKey: (u) => Key('adminUser-${u.id}'),
                onTap: _open,
                title: _email,
                leading: (context, u) => AdminAvatar(_email(u)),
                subtitle: (context, u) {
                  final at = _seen(u);
                  return [
                    l10n.workspacesCount(u.orgs),
                    if (at != null)
                      u.lastActiveAt != null ? l10n.lastActive(relativeTime(at, context)) : l10n.lastSignIn(relativeTime(at, context)),
                    ?_platformLabel(u),
                    if (u.country != null) u.country!,
                    if (u.cost30dUsd != null && u.cost30dUsd! > 0) '${cost(u)} in 30 days',
                    'joined ${u.createdAt.formattedDate(context)}',
                  ].join(' · ');
                },
                badges: (context, u) => [
                  _statusPill(context, u),
                  if (u.paid != null) _planPill(u),
                  if (u.team == true) _teamPill(context),
                ],
                trailing: (context, u) => AdminActionsMenu(actions: _actions(u)),
                columns: [
                  AdminColumn(
                    label: l10n.adminUsersSortEmail,
                    flex: 4,
                    cell: (context, u) => Row(
                      children: [
                        AdminAvatar(_email(u)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _email(u),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (c?.paid != null) ...[
                    AdminColumn(label: 'Plan', flex: 2, cell: (context, u) => Align(alignment: AlignmentDirectional.centerStart, child: _planPill(u))),
                    AdminColumn(
                      label: 'Platform',
                      flex: 2,
                      cell: (context, u) => Text(
                        [?_platformLabel(u), if (u.country != null) u.country!].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: muted,
                      ),
                    ),
                    AdminColumn(label: '30d cost', flex: 2, numeric: true, cell: (context, u) => Text(cost(u))),
                    AdminColumn(label: l10n.adminUsersJoined, flex: 2, cell: (context, u) => Text(u.createdAt.formattedDate(context), style: muted)),
                  ] else
                    AdminColumn(label: l10n.adminWorkspaces, flex: 2, numeric: true, cell: (context, u) => Text('${u.orgs}')),
                  AdminColumn(label: l10n.adminUsersSortLastActive, flex: 2, cell: (context, u) => lastSeen(context, u, style: muted)),
                  AdminColumn(
                    label: l10n.adminPeopleStatus,
                    flex: 2,
                    cell: (context, u) => Wrap(spacing: 6, runSpacing: 4, children: [_statusPill(context, u), if (u.team == true) _teamPill(context)]),
                  ),
                ],
              ),
            if (page.hasMore == true)
              Padding(
                padding: const EdgeInsets.only(top: AppSpace.md),
                child: Center(
                  child: OutlinedButton(
                    key: const Key('adminUsersLoadMore'),
                    onPressed: () => setState(() => _limit += _pageSize),
                    child: const Text('Load more users'),
                  ),
                ),
              ),
            const SizedBox(height: AppSpace.lg),
            const AdminAnchor(id: AdminAnchors.inactivity, child: InactivityCard()),
          ],
        );
      },
    );
  }
}

/// One account: who it is, when it was here, and keeping it. Pops true/false to keep or stop.
class _UserSheet extends StatelessWidget {
  const _UserSheet({required this.user});
  final AdminUser user;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final u = user;
    Widget when(DateTime? at) => at == null ? Text(l10n.adminUsersNever) : TimeAgo(at);
    return AdminDetailSheet(
      key: const Key('adminUserSheet'),
      leading: AdminAvatar(_email(u), size: 44),
      title: _email(u),
      pill: _statusPill(context, u),
      rows: [
        AdminIdRow(id: u.id),
        AdminKeyValue(label: l10n.adminWorkspaces, value: Text('${u.orgs}')),
        AdminKeyValue(label: l10n.adminUsersJoined, value: TimeAgo(u.createdAt)),
        AdminKeyValue(label: l10n.adminUsersSortLastActive, value: when(u.lastActiveAt)),
        AdminKeyValue(label: l10n.adminUsersLastSignIn, value: when(u.lastSignInAt)),
        if (u.keep != null) AdminKeyValue(label: l10n.inactivityKept, value: Text(u.keep! ? l10n.adminPeopleYes : l10n.adminPeopleNo)),
        if (u.team != null) AdminKeyValue(label: l10n.adminUsersTeam, value: Text(u.team! ? l10n.adminPeopleYes : l10n.adminPeopleNo)),
      ],
      actions: [
        if (u.keep != null)
          OutlinedButton.icon(
            key: const Key('sheetKeepUser'),
            onPressed: () => Navigator.pop(context, !u.keep!),
            icon: Icon(u.keep! ? LucideIcons.shieldOff : LucideIcons.shieldCheck, size: 18),
            label: Text(u.keep! ? l10n.adminUsersStopKeeping : l10n.keepAccount),
          ),
      ],
    );
  }
}
