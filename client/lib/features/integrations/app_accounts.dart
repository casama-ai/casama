import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../l10n/generated/app_localizations.dart';

/// Whether [i] is a multi-app hub (Composio or Pipedream).
bool isHubIntegration(Integration i) =>
    i.kind == IntegrationKind.composio || i.kind == IntegrationKind.pipedream;

/// One connected account for an app — either a hub account (`integration_accounts` row inside
/// Composio/Pipedream) or a direct/native `Integration` row (Direct OAuth MCP, Google Direct,
/// native Zoho, API-key app).
class ConnectedAppAccount {
  const ConnectedAppAccount({
    required this.id,
    required this.integrationId,
    required this.isHub,
    required this.appKey,
    this.toolkit,
    this.appId,
    this.label,
    this.identifier,
    this.accountKey,
    required this.isDefault,
    required this.isConnected,
    required this.hasError,
    this.reconnectRecommended = false,
    required this.botIds,
    this.hub,
    this.direct,
  });

  /// Hub: `integration_accounts.id` (or fallback synthetic id for legacy servers); Direct: `integration.id`.
  final String id;
  final String integrationId;
  final bool isHub;

  /// Grouping key: catalog `app_id` when known, else `toolkit` or `integration.id`.
  final String appKey;
  final String? toolkit;
  final String? appId;
  final String? label;
  final String? identifier;
  final String? accountKey;
  final bool isDefault;
  final bool isConnected;
  final bool hasError;
  final bool reconnectRecommended;
  final List<String> botIds;
  final Integration? hub;
  final Integration? direct;

  /// Primary title for this account row: user label > auto-discovered email/workspace > fallback.
  /// The fallback is never the bots' account key: an account whose email wasn't found yet read
  /// "account_1" in Integrations > Gmail (the customer's build 128 round); it is "Account 1".
  String title(AppLocalizations l10n) {
    final l = label?.trim();
    if (l != null && l.isNotEmpty) return l;
    final idStr = identifier?.trim();
    if (idStr != null && idStr.isNotEmpty) return idStr;
    if (direct != null) return direct!.name;
    return l10n.connectedAccountNumbered(fallbackNumber);
  }

  /// The number in an automatic account key (`account_2` → 2), else 1.
  int get fallbackNumber {
    final m = RegExp(r'_(\d+)$').firstMatch(accountKey ?? '');
    final n = m == null ? null : int.tryParse(m.group(1)!);
    return n != null && n > 0 ? n : 1;
  }

  /// Orders accounts by their name; numbered ones last, by number.
  String get sortKey {
    final named = label?.trim().isNotEmpty == true
        ? label!.trim()
        : identifier?.trim().isNotEmpty == true
            ? identifier!.trim()
            : direct?.name;
    return named != null ? named.toLowerCase() : '\u{FFFF}${fallbackNumber.toString().padLeft(4, '0')}';
  }

  /// Whether the account has a name or an address of its own (not just the numbered fallback).
  bool get hasIdentity =>
      (label?.trim().isNotEmpty ?? false) || (identifier?.trim().isNotEmpty ?? false) || direct != null;

  /// Secondary line when both a custom label and an identifier exist.
  String? get displaySubtitle {
    final l = label?.trim();
    final idStr = identifier?.trim();
    if (l != null && l.isNotEmpty && idStr != null && idStr.isNotEmpty && l.toLowerCase() != idStr.toLowerCase()) {
      return idStr;
    }
    return null;
  }

  /// Compact one-line summary for grouped cards: "Work · oliver@casama.ai" or "oliver@casama.ai".
  String summary(AppLocalizations l10n) {
    final sub = displaySubtitle;
    return sub != null ? '${title(l10n)} · $sub' : title(l10n);
  }
}

/// All connected accounts grouped under one app (e.g. "Gmail" with Work & Personal, or "Linear"
/// with Stackwares & Personal).
class ConnectedAppGroup {
  const ConnectedAppGroup({
    required this.key,
    required this.name,
    required this.accounts,
    this.app,
    this.hub,
    this.toolkit,
  });

  /// Catalog `app_id` if known, else `hubId:toolkit` or direct `integration.id`.
  final String key;
  final String name;
  final List<ConnectedAppAccount> accounts;
  final CatalogApp? app;
  final Integration? hub;
  final String? toolkit;

  bool get isCatalogApp => app != null;
  bool get isHub => accounts.any((a) => a.isHub);
  int get accountCount => accounts.length;
  int get errorCount => accounts.where((a) => a.hasError).length;
  bool get hasReconnectRecommended => accounts.any((a) => a.reconnectRecommended);
  bool get allHealthy => errorCount == 0 && accounts.any((a) => a.isConnected);

  List<String> get unionBotIds {
    final set = <String>{};
    for (final a in accounts) {
      set.addAll(a.botIds);
    }
    return set.toList();
  }
}

String _titleCaseSlug(String slug) => slug
    .split(RegExp(r'[_\-\s]+'))
    .where((w) => w.isNotEmpty)
    .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
    .join(' ');

/// Every non-pending account across the workspace's Composio/Pipedream hubs — never collapsing
/// multiple accounts of the same toolkit!
final allHubAccountsProvider = FutureProvider<List<ConnectedAppAccount>>((ref) async {
  final integrations = await ref.watch(integrationsProvider.future);
  final hubs = [for (final i in integrations) if (isHubIntegration(i)) i];
  if (hubs.isEmpty) return const [];
  final catalog = ref.watch(appCatalogProvider).value?.apps ?? const <CatalogApp>[];
  final backend = ref.watch(backendProvider);

  final out = <ConnectedAppAccount>[];
  for (final hub in hubs) {
    // Prefer embedded hub.accounts when present (avoids N+1), otherwise fall back to providerAccounts()
    final embedded = hub.accounts;
    if (embedded != null && embedded.isNotEmpty) {
      for (final a in embedded) {
        if (a.status == IntegrationAccountStatusEnum.pending) continue;
        final app = catalog
            .where((c) =>
                (hub.kind == IntegrationKind.composio &&
                    c.composio?.toLowerCase() == a.toolkit.toLowerCase()) ||
                c.id == a.appId ||
                c.id == a.toolkit)
            .firstOrNull;
        out.add(ConnectedAppAccount(
          id: a.id,
          integrationId: hub.id,
          isHub: true,
          appKey: app?.id ?? '${hub.id}:${a.toolkit}',
          toolkit: a.toolkit,
          appId: app?.id ?? a.appId,
          label: a.label,
          identifier: a.accountIdentifier,
          accountKey: a.accountKey,
          isDefault: a.isDefault,
          isConnected: a.status == IntegrationAccountStatusEnum.connected,
          hasError: a.status == IntegrationAccountStatusEnum.error,
          reconnectRecommended: a.reconnectRecommended ?? false,
          botIds: a.botIds ?? hub.botIds ?? const [],
          hub: hub,
        ));
      }
      continue;
    }

    final remote = await backend.providerAccounts(hub.id).then<List<ProviderAccount>>(
          (a) => a,
          onError: (_) => const <ProviderAccount>[],
        );
    for (var idx = 0; idx < remote.length; idx++) {
      final a = remote[idx];
      if (a.app.isEmpty || a.status == ProviderAccountStatusEnum.pending) continue;
      final app = catalog
          .where((c) =>
              (hub.kind == IntegrationKind.composio &&
                  c.composio?.toLowerCase() == a.app.toLowerCase()) ||
              c.id == a.app)
          .firstOrNull;
      out.add(ConnectedAppAccount(
        id: a.id ?? '${hub.id}:${a.app}:$idx',
        integrationId: hub.id,
        isHub: true,
        appKey: app?.id ?? '${hub.id}:${a.app}',
        toolkit: a.app,
        appId: app?.id,
        label: a.label,
        identifier: a.accountIdentifier,
        accountKey: a.accountKey,
        isDefault: a.isDefault ?? idx == 0,
        isConnected: a.status == ProviderAccountStatusEnum.connected,
        hasError: a.status == ProviderAccountStatusEnum.error,
        reconnectRecommended: a.reconnectRecommended ?? false,
        botIds: a.botIds ?? hub.botIds ?? const [],
        hub: hub,
      ));
    }
  }
  return out;
});

/// Groups all connected catalog/hub app accounts by app so 1-account and multi-account apps share
/// the exact same unified UI (Settings → Apps → Connected, Browse badges, BotIntegrationsScreen).
final connectedAppGroupsProvider = FutureProvider<List<ConnectedAppGroup>>((ref) async {
  final integrations = await ref.watch(integrationsProvider.future);
  final hubAccounts = await ref.watch(allHubAccountsProvider.future);
  final catalog = ref.watch(appCatalogProvider).value?.apps ?? const <CatalogApp>[];
  final byCatalogId = {for (final a in catalog) a.id: a};

  final grouped = <String, List<ConnectedAppAccount>>{};
  final groupMeta = <String, ({String name, CatalogApp? app, Integration? hub, String? toolkit})>{};

  // 1. Add hub accounts
  for (final a in hubAccounts) {
    final cat = a.appId != null ? byCatalogId[a.appId!] : null;
    final key = cat?.id ?? a.appKey;
    grouped.putIfAbsent(key, () => []).add(a);
    groupMeta.putIfAbsent(
      key,
      () => (
        name: cat?.name ?? _titleCaseSlug(a.toolkit ?? key),
        app: cat,
        hub: a.hub,
        toolkit: a.toolkit,
      ),
    );
  }

  // 2. Add direct/native catalog integrations (non-hub, non-local, with an appId)
  for (final i in integrations) {
    if (isHubIntegration(i) || i.kind == IntegrationKind.localMcp) continue;
    final rawAppId = i.appId == 'gmail_inbox' ? 'gmail' : i.appId;
    if (rawAppId == null || rawAppId.isEmpty) continue;
    final cat = byCatalogId[rawAppId];
    final key = cat?.id ?? rawAppId;
    final acct = ConnectedAppAccount(
      id: i.id,
      integrationId: i.id,
      isHub: false,
      appKey: key,
      appId: key,
      label: i.accountLabel,
      identifier: i.accountIdentifier,
      isDefault: i.isDefault ?? false,
      isConnected: i.status == IntegrationStatusEnum.ok,
      hasError: i.status == IntegrationStatusEnum.error,
      botIds: i.botIds ?? const [],
      direct: i,
    );
    grouped.putIfAbsent(key, () => []).add(acct);
    groupMeta.putIfAbsent(
      key,
      () => (name: cat?.name ?? i.name, app: cat, hub: null, toolkit: null),
    );
  }

  final groups = <ConnectedAppGroup>[];
  for (final entry in grouped.entries) {
    final meta = groupMeta[entry.key]!;
    final accts = List<ConnectedAppAccount>.from(entry.value)
      ..sort((a, b) {
        if (a.isDefault != b.isDefault) return a.isDefault ? -1 : 1;
        return a.sortKey.compareTo(b.sortKey);
      });
    groups.add(ConnectedAppGroup(
      key: entry.key,
      name: meta.name,
      accounts: accts,
      app: meta.app,
      hub: meta.hub,
      toolkit: meta.toolkit,
    ));
  }
  groups.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  return groups;
});

/// Count of connected accounts per catalog app id (for Browse badges: "Connected" vs "2 connected").
final connectedAccountCountByAppProvider = Provider<Map<String, int>>((ref) {
  final groups = ref.watch(connectedAppGroupsProvider).value ?? const <ConnectedAppGroup>[];
  return {
    for (final g in groups)
      if (g.app != null && g.accounts.any((a) => a.isConnected))
        g.app!.id: g.accounts.where((a) => a.isConnected).length,
  };
});

/// Catalog apps that share the same Composio toolkit (e.g. microsoft_outlook & microsoft_calendar).
List<CatalogApp> sharedToolkitApps(List<CatalogApp> catalog, String? toolkit, String excludeAppId) {
  if (toolkit == null || toolkit.isEmpty) return const [];
  final lower = toolkit.toLowerCase();
  return catalog
      .where((c) => c.id != excludeAppId && c.composio?.toLowerCase() == lower)
      .toList();
}
