import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart' show AdminOverview, AdminSearchHit, AdminSearchHitKindEnum, AdminSearchResponse;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/page.dart';
import '../../ui/shell_header.dart';
import 'admin_attention.dart';
import 'admin_jumps.dart';
import 'admin_lock_chip.dart';
import 'admin_nav.dart';
import 'admin_search.dart';
import 'admin_security_gate.dart';
import 'costs/costs_tab.dart';
import 'domains_tab.dart';
import 'growth_tab.dart';
import 'health_tab.dart';
import 'mail_tab.dart';
import 'overview_tab.dart';
import 'partners_tab.dart';
import 'pricing_tab.dart';
import 'revenue_tab.dart';
import 'promotions_tab.dart';
import 'reports_tab.dart' show SupportTicketsTab;
import 'security_tab.dart';
import 'selfhost_licenses_tab.dart';
import 'services_tab.dart';
import 'testimonials_tab.dart';
import 'trust_safety_tab.dart';
import 'user_detail_view.dart';
import 'users_tab.dart';
import 'vendors_tab.dart';
import 'waitlist_tab.dart';
import 'workspace_detail_view.dart';
import 'workspaces_tab.dart';

export 'overview_tab.dart' show adminOverviewProvider;

/// Minimum width to show the unified User/Workspace detail inspector beside the list.
const double _kInspectorPanelMinWidth = 1080;
const double _kInspectorPanelWidth = 480;

/// Owner admin console (docs/ADMIN-CONSOLE-V2-PLAN.md). Wide windows: a grouped side list
/// beside the open section, plus an optional side inspector for User / Workspace detail.
/// Phones: the overview is home, with the sections listed under it, and each section or detail
/// view opens inside the console with a back arrow.
///
/// Sections and detail views are state inside the console, never GoRouter routes: a new route
/// counts as leaving the page on top and locks the console (D-507).
class AdminScreen extends ConsumerWidget {
  const AdminScreen({super.key, this.tab, this.sub, this.user, this.org});

  /// The section to open on (`?tab=domains` from a notification), or the overview.
  final String? tab;
  final String? sub;
  final String? user;
  final String? org;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(adminOverviewProvider);
    if (overview is AsyncData<AdminOverview?> && overview.value == null) {
      return SubPage(
        title: context.l10n.adminConsole,
        body: EmptyState(icon: LucideIcons.lock, message: context.l10n.notInstanceOwner),
      );
    }
    return AdminSecurityGate(
      child: _UnlockedAdminScreen(tab: tab, sub: sub, user: user, org: org),
    );
  }
}

class _UnlockedAdminScreen extends ConsumerStatefulWidget {
  const _UnlockedAdminScreen({this.tab, this.sub, this.user, this.org});
  final String? tab;
  final String? sub;
  final String? user;
  final String? org;

  @override
  ConsumerState<_UnlockedAdminScreen> createState() => _UnlockedAdminScreenState();
}

class _UnlockedAdminScreenState extends ConsumerState<_UnlockedAdminScreen> {
  /// Null is home: the overview (on phones, with the section list).
  late AdminSection? _section;
  String? _subTab;
  String? _inspectUserId;
  String? _inspectOrgId;

  /// The console search (side list on wide windows, the home page on phones).
  final _search = TextEditingController();
  final _searchFocus = FocusNode();

  /// The setting a search result opens; its AdminAnchor scrolls to it and clears this.
  final _target = ValueNotifier<String?>(null);
  Timer? _targetTimeout;

  @override
  void initState() {
    super.initState();
    _applyParams(widget.tab, widget.sub, widget.user, widget.org);
  }

  void _applyParams(String? tab, String? sub, String? user, String? org) {
    final resolved = AdminSection.resolve(tab);
    final s = resolved?.$1;
    _section = s == AdminSection.overview ? null : s;
    _subTab = sub ?? resolved?.$2;
    _inspectUserId = (user != null && user.isNotEmpty) ? user : null;
    _inspectOrgId = (org != null && org.isNotEmpty) ? org : null;
    if (_inspectUserId != null && _section == null) {
      _section = AdminSection.users;
    } else if (_inspectOrgId != null && _section == null) {
      _section = AdminSection.workspaces;
    }
  }

  @override
  void dispose() {
    _targetTimeout?.cancel();
    _target.dispose();
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(_UnlockedAdminScreen old) {
    super.didUpdateWidget(old);
    if (old.tab != widget.tab || old.sub != widget.sub || old.user != widget.user || old.org != widget.org) {
      _applyParams(widget.tab, widget.sub, widget.user, widget.org);
    }
  }

  List<AdminSection> _sections(bool billingEnabled) =>
      [for (final s in AdminSection.values) if (!_billingOnly.contains(s) || billingEnabled) s];

  /// Sections that only mean something where billing is on (Casama Cloud).
  static const _billingOnly = {
    AdminSection.revenue,
    AdminSection.promotions,
    AdminSection.partners,
    AdminSection.selfhost,
  };

  void _open(AdminSection section, {String? subTab}) {
    final next = section == AdminSection.overview ? null : section;
    HapticsHelper.selection();
    setState(() {
      _section = next;
      _subTab = subTab;
      // Switching to a different top-level section closes the phone-mode full detail view.
      _inspectUserId = null;
      _inspectOrgId = null;
    });
    unawaited(
      Analytics.capture(
        'admin_section_switched',
        properties: {
          'section': section.id,
          'sub_tab': ?subTab,
        },
      ),
    );
  }

  void _openUser(String userId, {String source = 'users_list'}) {
    HapticsHelper.selection();
    setState(() {
      _inspectUserId = userId;
      _inspectOrgId = null;
    });
    unawaited(Analytics.capture('admin_user_detail_opened', properties: {'source': source}));
  }

  void _openWorkspace(String orgId, {String source = 'workspaces_list'}) {
    HapticsHelper.selection();
    setState(() {
      _inspectOrgId = orgId;
      _inspectUserId = null;
    });
    unawaited(Analytics.capture('admin_workspace_detail_opened', properties: {'source': source}));
  }

  void _closeInspector() {
    setState(() {
      _inspectUserId = null;
      _inspectOrgId = null;
    });
  }

  /// Opens a search result: its section, then scrolls to the setting. A setting that never shows
  /// (its card is hidden on this server) stops being waited for after a few seconds.
  void _goTo(AdminPlace place) {
    _targetTimeout?.cancel();
    _target.value = place.anchor;
    if (place.anchor != null) _targetTimeout = Timer(const Duration(seconds: 6), () => _target.value = null);
    unawaited(
      Analytics.capture(
        'admin_omnibox_selected',
        properties: {'kind': place.isSection ? 'section' : 'setting'},
      ),
    );
    _open(place.section);
  }

  /// Remounts the open section, so a search jump handed to the section it's already on applies.
  var _jumpGen = 0;

  /// "See all in <section>": opens the kind's section with the query in its search box.
  void _seeAll(AdminSearchHitKindEnum kind, String query) {
    unawaited(Analytics.capture('admin_omnibox_selected', properties: {'kind': 'see_all_${kind.value}'}));
    final (section, subTab) = _jump(kind, query);
    setState(() => _jumpGen++);
    _open(section, subTab: subTab);
  }

  /// Hands [query] to the section that lists [kind] and says which section that is.
  (AdminSection, String?) _jump(AdminSearchHitKindEnum kind, String query) {
    switch (kind) {
      case AdminSearchHitKindEnum.user:
        ref.read(adminUsersJumpProvider.notifier).set(AdminUsersView(query: query));
        return (AdminSection.users, null);
      case AdminSearchHitKindEnum.ticket:
        ref.read(adminTicketsJumpProvider.notifier).set(query);
        return (AdminSection.support, null);
      case AdminSearchHitKindEnum.feedback:
        ref.read(adminFeedbackJumpProvider.notifier).set(query);
        return (AdminSection.support, null);
      case AdminSearchHitKindEnum.waitlist:
        ref.read(adminWaitlistJumpProvider.notifier).set(query);
        return (AdminSection.waitlist, null);
      case AdminSearchHitKindEnum.workspace:
        return (AdminSection.workspaces, null);
      case AdminSearchHitKindEnum.domain:
        return (AdminSection.domains, null);
      case AdminSearchHitKindEnum.discount:
        return (AdminSection.promotions, 'discounts');
      case AdminSearchHitKindEnum.license:
        return (AdminSection.selfhost, null);
    }
  }

  void _goToEntity(AdminSearchHit hit) {
    unawaited(
      Analytics.capture('admin_omnibox_selected', properties: {'kind': hit.kind.value}),
    );
    switch (hit.kind) {
      case AdminSearchHitKindEnum.user:
        _open(AdminSection.users);
        _openUser(hit.id, source: 'search');
      case AdminSearchHitKindEnum.workspace:
        _open(AdminSection.workspaces);
        _openWorkspace(hit.id, source: 'search');
      case AdminSearchHitKindEnum.domain:
        _open(AdminSection.domains);
      case AdminSearchHitKindEnum.ticket:
        // The ticket's reference finds just that one.
        _seeAllQuiet(AdminSearchHitKindEnum.ticket, hit.subtitle ?? hit.title);
      case AdminSearchHitKindEnum.waitlist:
        _seeAllQuiet(AdminSearchHitKindEnum.waitlist, hit.title);
      case AdminSearchHitKindEnum.feedback:
        _seeAllQuiet(AdminSearchHitKindEnum.feedback, hit.title.replaceAll('…', '').trim());
      case AdminSearchHitKindEnum.discount:
        _open(AdminSection.promotions, subTab: 'discounts');
      case AdminSearchHitKindEnum.license:
        _open(AdminSection.selfhost);
    }
  }

  void _seeAllQuiet(AdminSearchHitKindEnum kind, String query) {
    final (section, subTab) = _jump(kind, query);
    setState(() => _jumpGen++);
    _open(section, subTab: subTab);
  }

  Future<void> _pick(List<AdminSection> sections) async {
    final picked = await showAdminSectionPicker(
      context,
      sections: sections,
      current: _section ?? AdminSection.overview,
    );
    if (picked == null || !mounted) return;
    if (picked is AdminPlace) {
      _goTo(picked);
    } else if (picked is AdminSearchHit) {
      _goToEntity(picked);
    }
  }

  Widget _body(AdminSection section) => switch (section) {
    AdminSection.overview => const OverviewTab(),
    AdminSection.growth => GrowthTab(initialSubTab: _subTab),
    AdminSection.health => HealthTab(initialSubTab: _subTab),
    AdminSection.revenue => const RevenueTab(),
    AdminSection.costs => const CostsTab(),
    AdminSection.pricing => const PricingTab(),
    AdminSection.vendors => const VendorsTab(),
    AdminSection.promotions => PromotionsTab(initialSubTab: _subTab),
    AdminSection.partners => const PartnersTab(),
    AdminSection.selfhost => const SelfhostLicensesTab(),
    AdminSection.users => const UsersTab(),
    AdminSection.workspaces => const WorkspacesTab(),
    AdminSection.waitlist => const AdminWaitlistTab(),
    AdminSection.support => const SupportTicketsTab(),
    AdminSection.trustSafety => TrustSafetyTab(initialSubTab: _subTab),
    AdminSection.testimonials => const TestimonialsTab(),
    AdminSection.services => const ServicesTab(),
    AdminSection.domains => const AdminDomainsTab(),
    AdminSection.mail => const AdminMailTab(),
    AdminSection.security => const AdminSecurityTab(),
  };

  void _focusSearch(bool wide, AdminSection? section, List<AdminSection> sections) {
    if (wide || section == null) {
      _searchFocus.requestFocus();
    } else {
      _pick(sections);
    }
  }

  /// Only the open section is built. The switch cross-fades so a change reads as a change.
  Widget _content(AdminSection section) => AnimatedSwitcher(
    duration: AppMotion.of(context, AppMotion.fast),
    switchInCurve: AppMotion.curve,
    child: KeyedSubtree(key: ValueKey('$section-$_jumpGen'), child: _body(section)),
  );

  Widget? _inspector({required bool isPanel}) {
    if (_inspectUserId != null) {
      return AdminUserDetailView(
        key: ValueKey('inspect-user-$_inspectUserId'),
        userId: _inspectUserId!,
        onClose: _closeInspector,
        isPanel: isPanel,
      );
    }
    if (_inspectOrgId != null) {
      return AdminWorkspaceDetailView(
        key: ValueKey('inspect-org-$_inspectOrgId'),
        orgId: _inspectOrgId!,
        onClose: _closeInspector,
        isPanel: isPanel,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final billingEnabled = ref.watch(billingProvider).value?.enabled ?? false;
    final sections = _sections(billingEnabled);
    final section = sections.contains(_section) ? _section : null;
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= AppBreakpoints.split;
    final canSidePanel = width >= _kInspectorPanelMinWidth;
    final current = section ?? AdminSection.overview;
    final hasInspector = _inspectUserId != null || _inspectOrgId != null;

    final Widget page;
    if (wide) {
      final inspector = _inspector(isPanel: canSidePanel);
      page = Scaffold(
        appBar: ShellHeader(title: l10n.adminConsole, actions: const [AdminLockChip()]),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AdminSideNav(
              sections: sections,
              selected: current,
              onSelect: (s) => _open(s),
              search: _search,
              searchFocus: _searchFocus,
              onFind: _goTo,
              onFindEntity: _goToEntity,
              onSeeAll: _seeAll,
            ),
            VerticalDivider(width: 1, thickness: 1, color: context.appColors.hairline),
            if (inspector != null && !canSidePanel)
              Expanded(child: RepaintBoundary(child: inspector))
            else ...[
              Expanded(child: RepaintBoundary(child: _content(current))),
              if (inspector != null && canSidePanel)
                RepaintBoundary(
                  child: Container(
                    key: const Key('adminInspectorPanel'),
                    width: _kInspectorPanelWidth,
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainerLow.withValues(
                        alpha: context.isDark ? 0.5 : 0.6,
                      ),
                      border: BorderDirectional(
                        start: BorderSide(color: context.appColors.hairline),
                      ),
                    ),
                    child: inspector,
                  ),
                ),
            ],
          ],
        ),
      );
    } else if (hasInspector) {
      page = PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _closeInspector();
        },
        child: Scaffold(
          appBar: ShellHeader(
            title: _inspectUserId != null ? l10n.adminUsers : l10n.adminWorkspaces,
            leading: BackButton(key: const Key('adminInspectorBack'), onPressed: _closeInspector),
            actions: const [AdminLockChip()],
          ),
          body: _inspector(isPanel: false)!,
        ),
      );
    } else if (section == null) {
      page = Scaffold(
        appBar: ShellHeader(title: l10n.adminConsole, actions: const [AdminLockChip()]),
        body: _PhoneHome(
          sections: sections,
          search: _search,
          searchFocus: _searchFocus,
          onSelect: (s) => _open(s),
          onFind: _goTo,
          onFindEntity: _goToEntity,
          onSeeAll: _seeAll,
        ),
      );
    } else {
      page = PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _open(AdminSection.overview);
        },
        child: Scaffold(
          appBar: ShellHeader(
            title: section.label(context),
            leading: BackButton(key: const Key('adminSectionBack'), onPressed: () => _open(AdminSection.overview)),
            titleTrailing: Icon(LucideIcons.chevronDown, size: 18, color: context.colorScheme.onSurfaceVariant),
            onTitleTap: () => _pick(sections),
            actions: const [AdminLockChip()],
          ),
          body: AdminTitleInAppBar(value: true, child: _content(section)),
        ),
      );
    }

    return AdminNav(
      current: current,
      onOpen: _open,
      onOpenUser: _openUser,
      onOpenWorkspace: _openWorkspace,
      target: _target,
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyK, meta: true): () => _pick(sections),
          const SingleActivator(LogicalKeyboardKey.keyK, control: true): () => _pick(sections),
          const SingleActivator(LogicalKeyboardKey.keyF, meta: true): () => _focusSearch(wide, section, sections),
          const SingleActivator(LogicalKeyboardKey.keyF, control: true): () => _focusSearch(wide, section, sections),
        },
        child: Focus(autofocus: true, child: page),
      ),
    );
  }
}

final _adminEntitySearchProvider = FutureProvider.autoDispose.family<AdminSearchResponse, String>(
  (ref, query) async {
    final q = query.trim();
    final none = AdminSearchResponse(items: const []);
    if (q.length < 2) return none;
    try {
      return await ref.watch(backendProvider).adminSearch(q, limit: 12);
    } catch (_) {
      return none;
    }
  },
);

/// The section a "See all" row opens for a kind.
AdminSection _seeAllSection(AdminSearchHitKindEnum kind) => switch (kind) {
  AdminSearchHitKindEnum.user => AdminSection.users,
  AdminSearchHitKindEnum.workspace => AdminSection.workspaces,
  AdminSearchHitKindEnum.domain => AdminSection.domains,
  AdminSearchHitKindEnum.ticket || AdminSearchHitKindEnum.feedback => AdminSection.support,
  AdminSearchHitKindEnum.discount => AdminSection.promotions,
  AdminSearchHitKindEnum.license => AdminSection.selfhost,
  AdminSearchHitKindEnum.waitlist => AdminSection.waitlist,
};

/// Kinds the server says have more matches than it sent, in the order the hits came.
List<AdminSearchHitKindEnum> _moreKinds(AdminSearchResponse r) => [
  for (final k in AdminSearchHitKindEnum.values)
    if (r.more?[k.value] == true) k,
];

String _seeAllLabel(BuildContext context, AdminSearchHitKindEnum kind) {
  final section = _seeAllSection(kind).label(context);
  return switch (kind) {
    AdminSearchHitKindEnum.feedback => 'See all feedback in $section',
    AdminSearchHitKindEnum.ticket => 'See all tickets in $section',
    _ => 'See all in $section',
  };
}

IconData _entityIcon(AdminSearchHitKindEnum kind) => switch (kind) {
  AdminSearchHitKindEnum.user => LucideIcons.user,
  AdminSearchHitKindEnum.workspace => LucideIcons.boxes,
  AdminSearchHitKindEnum.domain => LucideIcons.globe,
  AdminSearchHitKindEnum.ticket => LucideIcons.lifeBuoy,
  AdminSearchHitKindEnum.discount => LucideIcons.percent,
  AdminSearchHitKindEnum.license => LucideIcons.keyRound,
  AdminSearchHitKindEnum.waitlist => LucideIcons.hourglass,
  AdminSearchHitKindEnum.feedback => LucideIcons.lightbulb,
};

String _entityKindLabel(AdminSearchHitKindEnum kind) => switch (kind) {
  AdminSearchHitKindEnum.user => 'User',
  AdminSearchHitKindEnum.workspace => 'Workspace',
  AdminSearchHitKindEnum.domain => 'Domain',
  AdminSearchHitKindEnum.ticket => 'Ticket',
  AdminSearchHitKindEnum.discount => 'Discount',
  AdminSearchHitKindEnum.license => 'License',
  AdminSearchHitKindEnum.waitlist => 'Waitlist',
  AdminSearchHitKindEnum.feedback => 'Feedback',
};

/// The grouped section list beside the content on wide windows.
class AdminSideNav extends ConsumerStatefulWidget {
  const AdminSideNav({
    super.key,
    required this.sections,
    required this.selected,
    required this.onSelect,
    required this.search,
    this.searchFocus,
    required this.onFind,
    this.onFindEntity,
    this.onSeeAll,
  });
  final List<AdminSection> sections;
  final AdminSection selected;
  final ValueChanged<AdminSection> onSelect;
  final TextEditingController search;
  final FocusNode? searchFocus;
  final ValueChanged<AdminPlace> onFind;
  final ValueChanged<AdminSearchHit>? onFindEntity;
  final void Function(AdminSearchHitKindEnum kind, String query)? onSeeAll;

  @override
  ConsumerState<AdminSideNav> createState() => _AdminSideNavState();
}

class _AdminSideNavState extends ConsumerState<AdminSideNav> {
  String _debouncedQuery = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String v) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 220), () {
      if (mounted) setState(() => _debouncedQuery = v.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final badges = ref.watch(adminBadgesProvider);
    final sections = widget.sections;
    final query = widget.search.text;
    final searching = query.trim().isNotEmpty;
    final matches = searching ? searchAdminPlaces(context, adminPlaces(context, sections), query) : const <AdminPlace>[];
    final found = searching && _debouncedQuery.length >= 2 ? ref.watch(_adminEntitySearchProvider(_debouncedQuery)).value : null;
    final entities = found?.items ?? const <AdminSearchHit>[];
    final more = found == null ? const <AdminSearchHitKindEnum>[] : _moreKinds(found);
    return SizedBox(
      width: 232,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.sm, AppSpace.sm, AppSpace.sm, 0),
            child: AdminConsoleSearchField(
              controller: widget.search,
              focusNode: widget.searchFocus,
              onChanged: _onSearchChanged,
              onSubmitted: (_) {
                if (matches.isNotEmpty) {
                  widget.onFind(matches.first);
                } else if (entities.isNotEmpty) {
                  widget.onFindEntity?.call(entities.first);
                }
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpace.sm, AppSpace.xs, AppSpace.sm, AppSpace.xl),
              children: [
                if (searching) ...[
                  if (entities.isNotEmpty && widget.onFindEntity != null) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(AppSpace.sm, AppSpace.xs, AppSpace.sm, AppSpace.xxs),
                      child: Text(
                        'RECORDS',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          letterSpacing: 0.8,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    for (final e in entities)
                      ListTile(
                        key: Key('adminEntityFind-${e.kind.value}-${e.id}'),
                        dense: true,
                        visualDensity: VisualDensity.compact,
                        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
                        shape: RoundedRectangleBorder(borderRadius: AppRadius.rowAll),
                        leading: Icon(_entityIcon(e.kind), size: 17),
                        minLeadingWidth: 18,
                        title: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(
                          [_entityKindLabel(e.kind), if (e.subtitle != null) e.subtitle!].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => widget.onFindEntity!(e),
                      ),
                    if (widget.onSeeAll != null)
                      for (final k in more)
                        ListTile(
                          key: Key('adminSeeAll-${k.value}'),
                          dense: true,
                          visualDensity: VisualDensity.compact,
                          contentPadding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
                          shape: RoundedRectangleBorder(borderRadius: AppRadius.rowAll),
                          leading: const Icon(LucideIcons.arrowRight, size: 17),
                          minLeadingWidth: 18,
                          title: Text(_seeAllLabel(context, k), maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text('More ${_entityKindLabel(k).toLowerCase()} results', maxLines: 1),
                          onTap: () => widget.onSeeAll!(k, _debouncedQuery),
                        ),
                  ],
                  if (matches.isNotEmpty || entities.isEmpty)
                    AdminSearchResults(matches: matches, query: query, onOpen: widget.onFind, dense: true),
                ] else
                  ..._groups(context, badges),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _groups(BuildContext context, Map<AdminSection, AdminBadge> badges) {
    final sections = widget.sections;
    final selected = widget.selected;
    final onSelect = widget.onSelect;
    return [
      for (final group in AdminGroup.values) ...[
        if (group != AdminGroup.home)
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.sm, AppSpace.lg, AppSpace.sm, AppSpace.xxs),
            child: Text(
              adminGroupLabel(context, group).toUpperCase(),
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                letterSpacing: 0.8,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        for (final s in sections.where((s) => s.group == group))
          _SideNavItem(section: s, selected: s == selected, badge: badges[s], onTap: () => onSelect(s)),
      ],
    ];
  }
}

/// A phone's console home: the search box, then the overview with the sections under it, or,
/// while searching, the sections, settings, and entities that match.
class _PhoneHome extends ConsumerStatefulWidget {
  const _PhoneHome({
    required this.sections,
    required this.search,
    required this.searchFocus,
    required this.onSelect,
    required this.onFind,
    this.onFindEntity,
    this.onSeeAll,
  });
  final List<AdminSection> sections;
  final TextEditingController search;
  final FocusNode searchFocus;
  final ValueChanged<AdminSection> onSelect;
  final ValueChanged<AdminPlace> onFind;
  final ValueChanged<AdminSearchHit>? onFindEntity;
  final void Function(AdminSearchHitKindEnum kind, String query)? onSeeAll;

  @override
  ConsumerState<_PhoneHome> createState() => _PhoneHomeState();
}

class _PhoneHomeState extends ConsumerState<_PhoneHome> {
  String _debouncedQuery = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String v) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 220), () {
      if (mounted) setState(() => _debouncedQuery = v.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final query = widget.search.text;
    final searching = query.trim().isNotEmpty;
    final matches = searching ? searchAdminPlaces(context, adminPlaces(context, widget.sections), query) : const <AdminPlace>[];
    final found = searching && _debouncedQuery.length >= 2 ? ref.watch(_adminEntitySearchProvider(_debouncedQuery)).value : null;
    final entities = found?.items ?? const <AdminSearchHit>[];
    final more = found == null ? const <AdminSearchHitKindEnum>[] : _moreKinds(found);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpace.gutter, AppSpace.xs, AppSpace.gutter, AppSpace.xs),
          child: AdminConsoleSearchField(
            controller: widget.search,
            focusNode: widget.searchFocus,
            onChanged: _onSearchChanged,
            onSubmitted: (_) {
              if (matches.isNotEmpty) {
                widget.onFind(matches.first);
              } else if (entities.isNotEmpty) {
                widget.onFindEntity?.call(entities.first);
              }
            },
          ),
        ),
        Expanded(
          child: searching
              ? ListView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    AppSpace.gutter,
                    AppSpace.xs,
                    AppSpace.gutter,
                    AppSpace.xxl + MediaQuery.paddingOf(context).bottom,
                  ),
                  children: [
                    if (entities.isNotEmpty && widget.onFindEntity != null) ...[
                      const SectionHeader(title: 'Records'),
                      GroupedCard(
                        children: [
                          for (final e in entities)
                            GroupedTile(
                              key: Key('adminEntityFind-${e.kind.value}-${e.id}'),
                              icon: _entityIcon(e.kind),
                              title: e.title,
                              subtitle: [_entityKindLabel(e.kind), if (e.subtitle != null) e.subtitle!].join(' · '),
                              onTap: () => widget.onFindEntity!(e),
                            ),
                          if (widget.onSeeAll != null)
                            for (final k in more)
                              GroupedTile(
                                key: Key('adminSeeAll-${k.value}'),
                                icon: LucideIcons.arrowRight,
                                title: _seeAllLabel(context, k),
                                subtitle: 'More ${_entityKindLabel(k).toLowerCase()} results',
                                onTap: () => widget.onSeeAll!(k, _debouncedQuery),
                              ),
                        ],
                      ),
                      const SizedBox(height: AppSpace.md),
                    ],
                    if (matches.isNotEmpty || entities.isEmpty)
                      AdminSearchResults(matches: matches, query: query, onOpen: widget.onFind),
                  ],
                )
              : OverviewTab(sectionList: AdminSectionLinks(sections: widget.sections, onSelect: widget.onSelect)),
        ),
      ],
    );
  }
}

class _SideNavItem extends StatelessWidget {
  const _SideNavItem({required this.section, required this.selected, required this.onTap, this.badge});
  final AdminSection section;
  final bool selected;
  final AdminBadge? badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final fg = selected ? scheme.primary : scheme.onSurface;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? scheme.primary.withValues(alpha: context.isDark ? 0.18 : 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.row),
          child: InkWell(
            key: Key('adminNav-${section.id}'),
            borderRadius: BorderRadius.circular(AppRadius.row),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: 9),
              child: Row(
                children: [
                  Icon(section.icon, size: 18, color: selected ? scheme.primary : scheme.onSurfaceVariant),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Text(
                      section.label(context),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodyMedium?.copyWith(color: fg, fontWeight: selected ? FontWeight.w700 : FontWeight.w500),
                    ),
                  ),
                  if (badge != null) AdminBadgeDot(badge!),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The sections as grouped rows, under the overview on a phone.
class AdminSectionLinks extends ConsumerWidget {
  const AdminSectionLinks({super.key, required this.sections, required this.onSelect});
  final List<AdminSection> sections;
  final ValueChanged<AdminSection> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badges = ref.watch(adminBadgesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final group in AdminGroup.values)
          if (sections.any((s) => s.group == group && s != AdminSection.overview)) ...[
            if (group == AdminGroup.home)
              const SizedBox(height: AppSpace.md)
            else
              SectionHeader(title: adminGroupLabel(context, group)),
            GroupedCard(
              children: [
                for (final s in sections.where((s) => s.group == group && s != AdminSection.overview))
                  GroupedTile(
                    key: Key('adminNav-${s.id}'),
                    icon: s.icon,
                    title: s.label(context),
                    subtitle: s.description(context),
                    trailing: badges[s] == null
                        ? null
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AdminBadgeDot(badges[s]!),
                              Icon(LucideIcons.chevronRightDir, color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.7)),
                            ],
                          ),
                    onTap: () => onSelect(s),
                  ),
              ],
            ),
          ],
      ],
    );
  }
}

/// "Go to": type to find a section, setting, or live record (user/workspace/domain/ticket/license).
/// ⌘K / Ctrl+K, or the title on a phone. Returns [AdminPlace] or [AdminSearchHit].
Future<Object?> showAdminSectionPicker(
  BuildContext context, {
  required List<AdminSection> sections,
  required AdminSection current,
}) {
  return showDialog<Object>(
    context: context,
    builder: (c) => _SectionPicker(sections: sections, current: current),
  );
}

class _SectionPicker extends ConsumerStatefulWidget {
  const _SectionPicker({required this.sections, required this.current});
  final List<AdminSection> sections;
  final AdminSection current;

  @override
  ConsumerState<_SectionPicker> createState() => _SectionPickerState();
}

class _SectionPickerState extends ConsumerState<_SectionPicker> {
  String _query = '';
  String _debounced = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  List<AdminPlace> _matches(BuildContext context) {
    final places = adminPlaces(context, widget.sections);
    if (_query.trim().isEmpty) return [for (final p in places) if (p.isSection) p];
    return searchAdminPlaces(context, places, _query);
  }

  @override
  Widget build(BuildContext context) {
    final matches = _matches(context);
    final entities = _debounced.length >= 2
        ? (ref.watch(_adminEntitySearchProvider(_debounced)).value?.items ?? const <AdminSearchHit>[])
        : const <AdminSearchHit>[];
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.xxl),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460, maxHeight: 580),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.md, AppSpace.md, AppSpace.xs),
              child: TextField(
                key: const Key('adminSectionSearch'),
                autofocus: true,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: context.l10n.adminGoToSection,
                  prefixIcon: const Icon(LucideIcons.search, size: 18),
                ),
                onChanged: (v) {
                  setState(() => _query = v);
                  _debounce?.cancel();
                  _debounce = Timer(const Duration(milliseconds: 220), () {
                    if (mounted) setState(() => _debounced = v.trim());
                  });
                },
                onSubmitted: (_) {
                  if (matches.isNotEmpty) {
                    Navigator.pop(context, matches.first);
                  } else if (entities.isNotEmpty) {
                    Navigator.pop(context, entities.first);
                  }
                },
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: AppSpace.sm),
                children: [
                  for (final e in entities)
                    ListTile(
                      key: Key('adminPickEntity-${e.kind.value}-${e.id}'),
                      leading: Icon(_entityIcon(e.kind), size: 20),
                      title: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                      subtitle: Text(
                        [_entityKindLabel(e.kind), if (e.subtitle != null) e.subtitle!].join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () => Navigator.pop(context, e),
                    ),
                  for (final p in matches)
                    ListTile(
                      key: Key('adminPick-${p.id}'),
                      leading: Icon(p.icon, size: 20, color: p.isSection && p.section == widget.current ? context.colorScheme.primary : null),
                      title: Text(p.title, style: TextStyle(fontWeight: p.isSection && p.section == widget.current ? FontWeight.w700 : null)),
                      subtitle: Text(p.isSection ? (p.subtitle ?? '') : p.section.label(context), maxLines: 1, overflow: TextOverflow.ellipsis),
                      selected: p.isSection && p.section == widget.current,
                      onTap: () => Navigator.pop(context, p),
                    ),
                  if (matches.isEmpty && entities.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(AppSpace.lg),
                      child: Text(context.l10n.adminNoSectionMatch, textAlign: TextAlign.center),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
