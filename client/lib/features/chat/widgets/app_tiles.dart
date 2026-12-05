import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/analytics.dart';
import '../../../core/haptics.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/adaptive_modal.dart';
import '../../../ui/motion.dart';
import '../../integrations/app_accounts.dart';
import '../../integrations/app_detail_screen.dart' show BotAccountAccessSheet;
import '../../integrations/app_logo.dart';

/// The apps most people connect first, in the order shown (D-204). The server sends the gallery's
/// list with the catalog (D-372); this one is for older servers.
const starterAppIds = ['gmail', 'google_calendar', 'google_drive', 'notion', 'github', 'slack'];

/// Opens quick app management for [botId]: a fast toggle sheet when the workspace already has
/// connected apps, or straight to the Connect Apps catalog when nothing is connected yet.
Future<void> openBotApps(
  BuildContext context,
  WidgetRef ref, {
  required String botId,
  required String botName,
  required String source,
}) async {
  unawaited(
    Analytics.capture(
      'connect_apps_opened',
      properties: {'source': source},
    ),
  );
  void invalidate() {
    ref
      ..invalidate(integrationsProvider)
      ..invalidate(botIntegrationIdsProvider(botId))
      ..invalidate(allHubAccountsProvider)
      ..invalidate(connectedAppGroupsProvider);
  }

  final groups = ref.read(connectedAppGroupsProvider).value ?? const <ConnectedAppGroup>[];
  final integrations = ref.read(integrationsProvider).value ?? const <Integration>[];
  final hasDirect = integrations.any((i) => !isHubIntegration(i));

  if (groups.isEmpty && !hasDirect) {
    await context.pushOnce('/settings/integrations');
    invalidate();
    return;
  }

  final openCatalog = await showAdaptiveSheet<bool>(
    context: context,
    dialogMaxWidth: 460,
    contentPadsBottom: true,
    builder: (_) => _BotAppsSheet(botId: botId, botName: botName),
  );
  if (openCatalog == true && context.mounted) {
    await context.pushOnce('/settings/integrations');
    invalidate();
  }
}

/// Compact Calm UI pill under the empty-chat subtitle. Shows "Connect your apps" while this bot
/// has no apps attached, or a quiet status pill of this bot's connected apps + "+" once it does.
class ConnectAppTiles extends ConsumerWidget {
  const ConnectAppTiles({super.key, required this.botId, required this.botName, this.width});
  final String botId;
  final String botName;

  /// Optional width hint from the caller.
  final double? width;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ShowHide(child: _pill(context, ref));

  Widget? _pill(BuildContext context, WidgetRef ref) {
    final integrations = ref.watch(integrationsProvider).value;
    final attached = ref.watch(botIntegrationIdsProvider(botId)).value;
    if (integrations == null || attached == null) return null;
    final catalog = ref.watch(appCatalogProvider).value?.apps ?? const <CatalogApp>[];
    final groups = ref.watch(connectedAppGroupsProvider).value ?? const <ConnectedAppGroup>[];

    final botApps = <_BotAppBadge>[];
    final seenIntegrationIds = <String>{};
    for (final g in groups) {
      final enabled = g.accounts.any(
        (a) => a.isConnected && (a.botIds.contains(botId) || (!a.isHub && attached.contains(a.integrationId))),
      );
      if (!enabled) continue;
      for (final a in g.accounts) {
        if (!a.isHub) seenIntegrationIds.add(a.integrationId);
      }
      botApps.add(_BotAppBadge(appId: g.app?.id, name: g.name, color: g.app?.color));
    }
    for (final i in integrations) {
      if (isHubIntegration(i) || i.kind == IntegrationKind.localMcp || seenIntegrationIds.contains(i.id)) continue;
      if (!attached.contains(i.id)) continue;
      final appId = i.appId == 'gmail_inbox' ? 'gmail' : i.appId;
      final cat = appId == null ? null : catalog.where((a) => a.id == appId).firstOrNull;
      botApps.add(_BotAppBadge(appId: appId, name: cat?.name ?? i.name, color: cat?.color));
    }

    final l10n = context.l10n;
    if (botApps.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpace.md),
        child: Center(
          child: _HeroAppsPill(
            key: const Key('connectAppTiles'),
            onTap: () => openBotApps(
              context,
              ref,
              botId: botId,
              botName: botName,
              source: 'empty_chat',
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.puzzle, size: 15, color: context.colorScheme.onSurfaceVariant),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    l10n.connectAppsTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final shown = botApps.take(3).toList();
    final label = switch (botApps.length) {
      1 => _shortName(botApps.first.name),
      2 => '${_shortName(botApps[0].name)}, ${_shortName(botApps[1].name)}',
      final n => '$n ${l10n.mentionSectionApps}',
    };
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.md),
      child: Center(
        child: _HeroAppsPill(
          key: const Key('botConnectedAppsPill'),
          onTap: () => openBotApps(
            context,
            ref,
            botId: botId,
            botName: botName,
            source: 'empty_chat_connected',
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < shown.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                AppLogo(appId: shown[i].appId, name: shown[i].name, color: shown[i].color, size: 18),
              ],
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(LucideIcons.plus, size: 14, color: context.colorScheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _BotAppBadge {
  const _BotAppBadge({this.appId, required this.name, this.color});
  final String? appId;
  final String name;
  final String? color;
}

class _HeroAppsPill extends StatelessWidget {
  const _HeroAppsPill({super.key, required this.onTap, required this.child});
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final dark = context.isDark;
    return Material(
      color: (dark ? scheme.surfaceContainerHigh : scheme.surfaceContainerLowest).withValues(alpha: 0.84),
      shape: StadiumBorder(side: BorderSide(color: context.appColors.hairline)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 36, maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Quick toggle sheet for a single bot's apps right inside a chat, with a direct jump to connect
/// more apps in the catalog.
class _BotAppsSheet extends ConsumerWidget {
  const _BotAppsSheet({required this.botId, required this.botName});
  final String botId;
  final String botName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final attached = ref.watch(botIntegrationIdsProvider(botId)).value ?? const <String>{};
    final groups = ref.watch(connectedAppGroupsProvider).value ?? const <ConnectedAppGroup>[];
    final items = ref.watch(integrationsProvider).value ?? const <Integration>[];

    void invalidate() {
      ref
        ..invalidate(botIntegrationIdsProvider(botId))
        ..invalidate(integrationsProvider)
        ..invalidate(allHubAccountsProvider)
        ..invalidate(connectedAppGroupsProvider);
    }

    Future<void> toggleSingle(ConnectedAppAccount a, bool v) async {
      Haptic.select();
      await runGuarded(context, () async {
        final backend = ref.read(backendProvider);
        if (a.isHub) {
          await backend.setIntegrationAccountBots(a.integrationId, a.id, botId: botId, enabled: v);
        } else {
          await backend.setBotIntegration(botId, a.integrationId, v);
        }
      });
      invalidate();
    }

    Future<void> toggleDirect(Integration i, bool v) async {
      Haptic.select();
      await runGuarded(context, () => ref.read(backendProvider).setBotIntegration(botId, i.id, v));
      invalidate();
    }

    Future<void> openMulti(ConnectedAppGroup g) async {
      final currentIds = {
        for (final a in g.accounts)
          if (a.botIds.contains(botId)) a.id,
      };
      final selected = await showAdaptiveSheet<Set<String>>(
        context: context,
        dialogMaxWidth: 460,
        contentPadsBottom: true,
        builder: (_) => BotAccountAccessSheet(
          botName: botName,
          appName: g.name,
          accounts: g.accounts,
          initialSelectedIds: currentIds,
        ),
      );
      if (selected == null || !context.mounted) return;
      await runGuarded(context, () async {
        final backend = ref.read(backendProvider);
        for (final a in g.accounts) {
          final had = currentIds.contains(a.id);
          final want = selected.contains(a.id);
          if (had == want) continue;
          if (a.isHub) {
            await backend.setIntegrationAccountBots(a.integrationId, a.id, botId: botId, enabled: want);
          } else {
            await backend.setBotIntegration(botId, a.integrationId, want);
          }
        }
      });
      invalidate();
    }

    final groupedDirectIds = <String>{};
    final representedHubIds = <String>{};
    for (final g in groups) {
      for (final a in g.accounts) {
        if (a.isHub) {
          representedHubIds.add(a.integrationId);
        } else {
          groupedDirectIds.add(a.integrationId);
        }
      }
    }
    final ungrouped = [
      for (final i in items)
        if (!groupedDirectIds.contains(i.id) && !(isHubIntegration(i) && representedHubIds.contains(i.id))) i,
    ];

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.65),
        child: Column(
          key: const Key('botAppsSheet'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.sm, AppSpace.md, AppSpace.xs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.mentionSectionApps,
                    style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  if (botName.isNotEmpty)
                    Text(
                      botName,
                      style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  for (final g in groups)
                    if (g.accountCount == 1)
                      Builder(
                        builder: (_) {
                          final acct = g.accounts.first;
                          final on = acct.isHub
                              ? acct.botIds.contains(botId)
                              : attached.contains(acct.integrationId);
                          final sub = acct.hasIdentity && acct.summary(l10n) != g.name ? acct.summary(l10n) : null;
                          return ListTile(
                            key: Key('botAppsToggle-${g.key}'),
                            leading: AppLogo(appId: g.app?.id, name: g.name, color: g.app?.color, size: 32),
                            title: Text(g.name),
                            subtitle: sub != null ? Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis) : null,
                            trailing: Switch.adaptive(value: on, onChanged: (v) => toggleSingle(acct, v)),
                            onTap: () => toggleSingle(acct, !on),
                          );
                        },
                      )
                    else
                      ListTile(
                        key: Key('botAppsMulti-${g.key}'),
                        leading: AppLogo(appId: g.app?.id, name: g.name, color: g.app?.color, size: 32),
                        title: Text(g.name),
                        subtitle: Text(
                          '${g.accounts.where((a) => a.botIds.contains(botId)).length}/${g.accountCount}',
                        ),
                        trailing: Icon(LucideIcons.chevronRightDir, size: 18, color: scheme.onSurfaceVariant),
                        onTap: () => openMulti(g),
                      ),
                  for (final i in ungrouped)
                    ListTile(
                      key: Key('botAppsToggle-${i.id}'),
                      leading: AppLogo(appId: i.appId, name: i.name, size: 32),
                      title: Text(i.name),
                      trailing: Switch.adaptive(
                        value: attached.contains(i.id),
                        onChanged: (v) => toggleDirect(i, v),
                      ),
                      onTap: () => toggleDirect(i, !attached.contains(i.id)),
                    ),
                  ],
                ),
              ),
            ),
            Divider(height: 1, color: context.appColors.hairline),
            ListTile(
              key: const Key('botAppsConnectMore'),
              leading: Icon(LucideIcons.puzzle, size: 20, color: scheme.primary),
              title: Text(
                l10n.connectAppsTitle,
                style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: scheme.primary),
              ),
              trailing: Icon(LucideIcons.chevronRightDir, size: 18, color: scheme.onSurfaceVariant),
              onTap: () => Navigator.pop(context, true),
            ),
          ],
        ),
      ),
    );
  }
}

/// Drops suite prefixes ("Google Calendar" → "Calendar") on the compact hero status pill.
String _shortName(String name) {
  for (final brand in const ['Google ', 'Microsoft ']) {
    if (name.startsWith(brand) && name.length > brand.length) return name.substring(brand.length);
  }
  return name;
}
