import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/widgets.dart';

/// The console's groups, in the order the side list shows them.
enum AdminGroup { home, money, people, system }

/// Every section of the admin console (docs/ADMIN-CONSOLE-V2-PLAN.md). Only the open one is
/// built: no swiping through neighbours, so nothing is built or fetched on the way past.
enum AdminSection {
  overview('overview', AdminGroup.home, LucideIcons.layoutDashboard),
  growth('growth', AdminGroup.home, LucideIcons.trendingUp),
  health('health', AdminGroup.home, LucideIcons.heartPulse),
  revenue('revenue', AdminGroup.money, LucideIcons.badgeDollarSign),
  costs('costs', AdminGroup.money, LucideIcons.chartColumn),
  pricing('pricing', AdminGroup.money, LucideIcons.tag),
  vendors('vendors', AdminGroup.money, LucideIcons.gauge),
  promotions('promotions', AdminGroup.money, LucideIcons.percent),
  partners('partners', AdminGroup.money, LucideIcons.handshake),
  selfhost('selfhost', AdminGroup.money, LucideIcons.keyRound),
  users('users', AdminGroup.people, LucideIcons.user),
  workspaces('workspaces', AdminGroup.people, LucideIcons.boxes),
  waitlist('waitlist', AdminGroup.people, LucideIcons.listOrdered),
  support('support', AdminGroup.people, LucideIcons.lifeBuoy),
  trustSafety('trust-safety', AdminGroup.people, LucideIcons.shieldAlert),
  testimonials('testimonials', AdminGroup.people, LucideIcons.quote),
  services('services', AdminGroup.system, LucideIcons.slidersHorizontal),
  domains('domains', AdminGroup.system, LucideIcons.globe),
  mail('mail', AdminGroup.system, LucideIcons.mail),
  security('security', AdminGroup.system, LucideIcons.lockKeyhole);

  const AdminSection(this.id, this.group, this.icon);

  /// The `?tab=` value in links and notifications.
  final String id;
  final AdminGroup group;
  final IconData icon;

  /// Resolves a `?tab=` query parameter, including legacy section IDs (`reports`, `abuse`,
  /// `discounts`, `free-plans`, `resets`), into `(section, subTab)`.
  static (AdminSection, String?)? resolve(String? id) {
    if (id == null || id.isEmpty) return null;
    switch (id) {
      case 'reports':
        return (AdminSection.trustSafety, 'reports');
      case 'abuse':
        return (AdminSection.trustSafety, 'abuse');
      case 'discounts':
        return (AdminSection.promotions, 'discounts');
      case 'free-plans':
        return (AdminSection.promotions, 'free-plans');
      case 'resets':
        return (AdminSection.promotions, 'resets');
      case 'failures':
        return (AdminSection.health, 'failures');
    }
    for (final s in values) {
      if (s.id == id) return (s, null);
    }
    return null;
  }

  static AdminSection? fromId(String? id) => resolve(id)?.$1;

  String label(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      overview => l10n.adminOverview,
      growth => l10n.adminGrowth,
      health => 'Health & Speed',
      revenue => 'Revenue',
      costs => l10n.adminCosts,
      pricing => l10n.adminPricing,
      vendors => l10n.adminVendors,
      promotions => 'Promotions',
      partners => l10n.adminPartners,
      selfhost => l10n.adminSelfhost,
      users => l10n.adminUsers,
      workspaces => l10n.adminWorkspaces,
      waitlist => l10n.adminWaitlist,
      support => l10n.adminSupport,
      trustSafety => 'Trust & Safety',
      testimonials => l10n.adminTestimonials,
      services => 'Configuration',
      domains => l10n.adminDomains,
      mail => l10n.adminMail,
      security => l10n.adminSecurity,
    };
  }

  /// One line under the section's title.
  String description(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      overview => l10n.adminAboutOverview,
      growth => l10n.adminAboutGrowth,
      health => 'Service health, server and provider capacity, reply speed, and recent failed runs.',
      revenue => 'MRR, new and ended subscribers, refunds, and money in by plan, store and country.',
      costs => l10n.adminAboutCosts,
      pricing => l10n.adminAboutPricing,
      vendors => l10n.adminAboutVendors,
      promotions => 'Discount codes, free plans, and limit reset campaigns.',
      partners => l10n.adminAboutPartners,
      selfhost => l10n.adminAboutSelfhost,
      users => l10n.adminAboutUsers,
      workspaces => l10n.adminAboutWorkspaces,
      waitlist => l10n.adminAboutWaitlist,
      support => l10n.adminAboutSupport,
      trustSafety => 'Content reports, held links, abuse signals, clusters, and anti-abuse rules.',
      testimonials => l10n.adminAboutTestimonials,
      services => 'Models, connections, sandbox provider, remote app settings, and advanced tables.',
      domains => l10n.adminAboutDomains,
      mail => l10n.adminAboutMail,
      security => l10n.adminAboutSecurity,
    };
  }
}

String adminGroupLabel(BuildContext context, AdminGroup group) => switch (group) {
  AdminGroup.home => '',
  AdminGroup.money => context.l10n.adminGroupMoney,
  AdminGroup.people => context.l10n.adminGroupPeople,
  AdminGroup.system => context.l10n.adminGroupSystem,
};

/// Moves between sections and opens unified User / Workspace detail views from anywhere inside the
/// console without leaving `/settings/admin` (preserving the D-507 lock).
class AdminNav extends InheritedWidget {
  const AdminNav({
    super.key,
    required this.current,
    required this.onOpen,
    this.onOpenUser,
    this.onOpenWorkspace,
    this.target,
    required super.child,
  });

  final AdminSection? current;
  final void Function(AdminSection section, {String? subTab}) onOpen;
  final void Function(String userId, {String source})? onOpenUser;
  final void Function(String orgId, {String source})? onOpenWorkspace;

  /// The setting a search result asked for (an `AdminAnchor` id); the anchor clears it once shown.
  final ValueNotifier<String?>? target;

  static AdminNav? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<AdminNav>();

  /// Opens [section] (with an optional [subTab]); does nothing outside the console.
  static void open(BuildContext context, AdminSection section, {String? subTab}) =>
      maybeOf(context)?.onOpen(section, subTab: subTab);

  /// Opens the unified user detail view inside the console.
  static void openUser(BuildContext context, String userId, {String source = 'users_list'}) =>
      maybeOf(context)?.onOpenUser?.call(userId, source: source);

  /// Opens Users showing the people behind a number (ADMIN-VISIBILITY-PLAN §4 item 8): a filter
  /// (`paid`, `trial`, `active_7d`, …), a search, and narrowing to customers or a join range.
  static void openUsers(
    BuildContext context, {
    String? filter,
    String? query,
    String? sort,
    String? platform,
    String? source,
    String? country,
    DateTime? joinedFrom,
    DateTime? joinedTo,
    bool excludeTeam = false,
  }) {
    if (maybeOf(context) == null) return;
    ProviderScope.containerOf(context, listen: false)
        .read(adminUsersJumpProvider.notifier)
        .set(
          AdminUsersView(
            filter: filter,
            query: query,
            sort: sort,
            platform: platform,
            source: source,
            country: country,
            joinedFrom: joinedFrom,
            joinedTo: joinedTo,
            excludeTeam: excludeTeam,
          ),
        );
    open(context, AdminSection.users);
  }

  /// Opens the unified workspace detail view inside the console.
  static void openWorkspace(BuildContext context, String orgId, {String source = 'workspaces_list'}) =>
      maybeOf(context)?.onOpenWorkspace?.call(orgId, source: source);

  @override
  bool updateShouldNotify(AdminNav old) =>
      old.current != current ||
      old.onOpen != onOpen ||
      old.onOpenUser != onOpenUser ||
      old.onOpenWorkspace != onOpenWorkspace ||
      old.target != target;
}

/// A Users list view handed over by another section: Users applies it once when it opens,
/// in place of its saved view.
@immutable
class AdminUsersView {
  const AdminUsersView({
    this.filter,
    this.query,
    this.sort,
    this.platform,
    this.source,
    this.country,
    this.joinedFrom,
    this.joinedTo,
    this.excludeTeam = false,
  });
  final String? filter;
  final String? query;
  final String? sort;
  final String? platform;
  final String? source;
  final String? country;
  final DateTime? joinedFrom;
  final DateTime? joinedTo;
  final bool excludeTeam;
}

/// One-shot Users view handed off when another section (Growth, Overview, Who's online) jumps to
/// the people behind a number or to one person.
class AdminUsersJump extends Notifier<AdminUsersView?> {
  @override
  AdminUsersView? build() => null;

  void set(AdminUsersView? view) => state = view;

  AdminUsersView? take() {
    final v = state;
    if (v != null) state = null;
    return v;
  }
}

final adminUsersJumpProvider = NotifierProvider<AdminUsersJump, AdminUsersView?>(AdminUsersJump.new);

/// Whether the shell already shows the section's name in the app bar (phones). Then
/// [AdminSectionHeader] leaves the title out and keeps the description and actions.
class AdminTitleInAppBar extends InheritedWidget {
  const AdminTitleInAppBar({super.key, required this.value, required super.child});
  final bool value;

  static bool of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<AdminTitleInAppBar>()?.value ?? false;

  @override
  bool updateShouldNotify(AdminTitleInAppBar old) => old.value != value;
}
