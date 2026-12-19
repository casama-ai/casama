import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/advanced_section.dart';
import '../../ui/app_card.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/page.dart';
import 'app_accounts.dart';
import 'app_logo.dart';
import 'connect_app_sheet.dart';
import 'integrations_screen.dart';

const _quickAccountLabels = ['Work', 'Personal', 'Team', 'Client'];

/// Unified detail screen for any connected catalog app (or uncataloged hub toolkit), whether it
/// has 1 account or 5 — across Composio, Pipedream, Direct OAuth, Zoho, and API-key connections.
class AppDetailScreen extends ConsumerStatefulWidget {
  const AppDetailScreen({
    super.key,
    required this.appKey,
    this.hubId,
    this.toolkit,
  });

  /// Catalog `app_id` (e.g. `gmail`, `linear`) or `hubId:toolkit` for uncataloged hub apps.
  final String appKey;
  final String? hubId;
  final String? toolkit;

  @override
  ConsumerState<AppDetailScreen> createState() => _AppDetailScreenState();
}

class _AppDetailScreenState extends ConsumerState<AppDetailScreen> {
  var _testing = false;

  void _invalidateAll([Iterable<String> botIds = const []]) {
    if (!mounted) return;
    ref.invalidate(integrationsProvider);
    ref.invalidate(allHubAccountsProvider);
    ref.invalidate(connectedAppGroupsProvider);
    ref.invalidate(hubAppsProvider);
    for (final b in botIds) {
      ref.invalidate(botIntegrationIdsProvider(b));
    }
  }

  Future<void> _testGroup(ConnectedAppGroup group) async {
    setState(() => _testing = true);
    final ids = {for (final a in group.accounts) a.integrationId};
    IntegrationTestResult? last;
    for (final id in ids) {
      last = await runGuarded(
        context,
        () => ref.read(backendProvider).testIntegration(id),
      );
    }
    if (!mounted) return;
    setState(() => _testing = false);
    _invalidateAll();
    if (last == null) return;
    if (last.ok) {
      showSuccess(context, context.l10n.integrationOk(last.tools.length));
    } else {
      showFailure(context, context.l10n.integrationFailed(last.error ?? 'Error'));
    }
  }

  Future<void> _renameAccount(ConnectedAppAccount account) async {
    final next = await showAdaptiveSheet<String>(
      context: context,
      dialogMaxWidth: 440,
      contentPadsBottom: true,
      builder: (_) => _RenameAccountSheet(
        initialLabel: account.label ?? '',
        identifier: account.identifier,
      ),
    );
    if (next == null || !mounted) return;
    final trimmed = next.trim();
    await runGuarded(context, () async {
      final backend = ref.read(backendProvider);
      if (account.isHub) {
        await backend.updateIntegrationAccount(
          account.integrationId,
          account.id,
          label: trimmed.isEmpty ? null : trimmed,
        );
      } else {
        await backend.updateDirectIntegrationAccount(
          account.integrationId,
          accountLabel: trimmed.isEmpty ? null : trimmed,
        );
      }
    });
    _invalidateAll();
  }

  Future<void> _setDefault(ConnectedAppAccount account) async {
    Haptic.select();
    await runGuarded(context, () async {
      final backend = ref.read(backendProvider);
      if (account.isHub) {
        await backend.updateIntegrationAccount(
          account.integrationId,
          account.id,
          isDefault: true,
        );
      } else {
        await backend.updateDirectIntegrationAccount(
          account.integrationId,
          isDefault: true,
        );
      }
    });
    _invalidateAll();
  }

  Future<void> _reconnectAccount(ConnectedAppGroup group, ConnectedAppAccount account) async {
    final app = group.app;
    if (app != null) {
      await showConnectApp(
        context,
        app,
        reconnect: account.direct,
        reconnectAccountId: account.isHub ? account.id : null,
        source: 'app_detail',
      );
      _invalidateAll();
    }
  }

  Future<void> _disconnectOne(
    ConnectedAppGroup group,
    ConnectedAppAccount account,
    List<CatalogApp> sharedApps,
  ) async {
    final name = account.summary(context.l10n);
    final sharedNote = sharedApps.isNotEmpty
        ? ' This removes access for both ${group.name} and ${sharedApps.map((a) => a.name).join(', ')}.'
        : '';
    final otherNote = group.accountCount > 1
        ? ' Your other ${group.name} account${group.accountCount > 2 ? 's' : ''} won\'t be affected.'
        : '';
    final l10n = context.l10n;
    final ok = await showConfirm(
      context: context,
      title: l10n.disconnectAccountTitle(name),
      message: l10n.disconnectAccountBody(sharedNote, otherNote),
      confirmLabel: l10n.disconnect,
      destructive: true,
      confirmKey: const Key('confirmDisconnectAccount'),
    );
    if (!ok || !mounted) return;
    await runGuarded(context, () async {
      final backend = ref.read(backendProvider);
      if (account.isHub) {
        await backend.deleteIntegrationAccount(account.integrationId, account.id);
      } else {
        await backend.deleteIntegration(account.integrationId);
      }
    });
    _invalidateAll(account.botIds);
    if (group.accountCount <= 1 && mounted) {
      await Navigator.of(context).maybePop();
    }
  }

  Future<void> _disconnectAll(ConnectedAppGroup group) async {
    final l10n = context.l10n;
    final ok = await showConfirm(
      context: context,
      title: l10n.disconnectAllAccountsTitle(group.accountCount, group.name),
      message: l10n.disconnectAllAccountsBody(group.name),
      confirmLabel: l10n.disconnect,
      destructive: true,
      confirmKey: const Key('confirmDisconnectAllAccounts'),
    );
    if (!ok || !mounted) return;
    await runGuarded(context, () async {
      final backend = ref.read(backendProvider);
      for (final a in group.accounts) {
        if (a.isHub) {
          await backend.deleteIntegrationAccount(a.integrationId, a.id);
        } else {
          await backend.deleteIntegration(a.integrationId);
        }
      }
    });
    _invalidateAll(group.unionBotIds);
    if (mounted) await Navigator.of(context).maybePop();
  }

  Future<void> _toggleSingleAccountBot(
    ConnectedAppAccount account,
    String botId,
    bool enabled,
  ) async {
    Haptic.select();
    await runGuarded(context, () async {
      final backend = ref.read(backendProvider);
      if (account.isHub) {
        await backend.setIntegrationAccountBots(
          account.integrationId,
          account.id,
          botId: botId,
          enabled: enabled,
        );
      } else {
        await backend.setBotIntegration(botId, account.integrationId, enabled);
      }
    });
    _invalidateAll([botId]);
  }

  Future<void> _openBotAccountAccess(ConnectedAppGroup group, Bot bot) async {
    final currentIds = {
      for (final a in group.accounts)
        if (a.botIds.contains(bot.id)) a.id,
    };
    final selected = await showAdaptiveSheet<Set<String>>(
      context: context,
      dialogMaxWidth: 460,
      contentPadsBottom: true,
      builder: (_) => BotAccountAccessSheet(
        botName: bot.name,
        appName: group.name,
        accounts: group.accounts,
        initialSelectedIds: currentIds,
      ),
    );
    if (selected == null || !mounted) return;
    await runGuarded(context, () async {
      final backend = ref.read(backendProvider);
      for (final a in group.accounts) {
        final had = currentIds.contains(a.id);
        final want = selected.contains(a.id);
        if (had == want) continue;
        if (a.isHub) {
          await backend.setIntegrationAccountBots(
            a.integrationId,
            a.id,
            botId: bot.id,
            enabled: want,
          );
        } else {
          await backend.setBotIntegration(bot.id, a.integrationId, want);
        }
      }
    });
    _invalidateAll([bot.id]);
  }

  @override
  Widget build(BuildContext context) {
    final groupsAsync = ref.watch(connectedAppGroupsProvider);
    final bots = ref.watch(botsProvider).value ?? const <Bot>[];
    final catalog = ref.watch(appCatalogProvider).value?.apps ?? const <CatalogApp>[];
    final scheme = context.colorScheme;
    final colors = context.appColors;
    final t = context.textTheme;

    return groupsAsync.when(
      loading: () => SubPage(
        title: widget.appKey,
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => SubPage(
        title: widget.appKey,
        body: Center(child: Text(errorText(context, e))),
      ),
      data: (groups) {
        final group = groups.where((g) {
          if (g.key == widget.appKey) return true;
          if (widget.hubId != null &&
              widget.toolkit != null &&
              g.hub?.id == widget.hubId &&
              g.toolkit?.toLowerCase() == widget.toolkit!.toLowerCase()) {
            return true;
          }
          return false;
        }).firstOrNull;

        final l10n = context.l10n;
        if (group == null) {
          return SubPage(
            title: widget.appKey,
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpace.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l10n.noConnectedAccountsForApp, style: t.bodyMedium),
                    const SizedBox(height: AppSpace.sm),
                    FilledButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: Text(l10n.back),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final shared = sharedToolkitApps(catalog, group.toolkit, group.app?.id ?? '');
        final allTools = _toolsForGroup(group);

        return SubPage(
          title: group.name,
          body: PageColumn(
            children: [
              // 1. Hero card
              GroupedCard(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpace.md),
                    child: Row(
                      children: [
                        AppLogo(
                          appId: group.app?.id,
                          name: group.name,
                          color: group.app?.color,
                          size: 56,
                        ),
                        const SizedBox(width: AppSpace.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(group.name, style: t.titleMedium),
                              const SizedBox(height: 4),
                              _AggregateStatusPill(group: group),
                            ],
                          ),
                        ),
                        FilledButton.tonal(
                          onPressed: _testing ? null : () => _testGroup(group),
                          child: _testing
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : Text(l10n.test),
                        ),
                      ],
                    ),
                  ),
                  if (shared.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(AppSpace.md, 10, AppSpace.md, 12),
                      decoration: BoxDecoration(
                        border: Border(top: BorderSide(color: scheme.outlineVariant)),
                      ),
                      child: Row(
                        children: [
                          Icon(LucideIcons.info, size: 15, color: scheme.onSurfaceVariant),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.accountsSharedWithNote(shared.map((a) => a.name).join(', ')),
                              style: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),

              const SizedBox(height: AppSpace.lg),

              // 2. Accounts section
              SectionHeader(title: l10n.accountsSectionTitle),
              const SizedBox(height: AppSpace.xs),
              GroupedCard(
                children: [
                  for (final acct in group.accounts)
                    _AccountRow(
                      account: acct,
                      showDefaultBadge: group.accountCount >= 2 && acct.isDefault,
                      canSetDefault: group.accountCount >= 2 && !acct.isDefault,
                      onRename: () => _renameAccount(acct),
                      onSetDefault: () => _setDefault(acct),
                      onReconnect: group.app != null
                          ? () => _reconnectAccount(group, acct)
                          : null,
                      onDisconnect: () => _disconnectOne(group, acct, shared),
                    ),
                ],
              ),
              if (group.app != null) ...[
                const SizedBox(height: AppSpace.sm),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.tonalIcon(
                    key: const Key('addAnotherAccount'),
                    icon: const Icon(LucideIcons.plus, size: 16),
                    label: Text(l10n.addAnotherAppAccount(group.name)),
                    onPressed: () async {
                      await showConnectApp(
                        context,
                        group.app!,
                        addAnother: true,
                        source: 'app_detail',
                      );
                      _invalidateAll();
                    },
                  ),
                ),
              ],

              const SizedBox(height: AppSpace.lg),

              // 3. Bots with access
              if (bots.isNotEmpty) ...[
                SectionHeader(title: l10n.botsWithAccessTitle),
                const SizedBox(height: AppSpace.xs),
                GroupedCard(
                  children: [
                    for (final bot in bots)
                      if (group.accountCount == 1)
                        ListTile(
                          leading: BotAvatar(
                            name: bot.name,
                            avatar: bot.avatarUrl,
                            size: 34,
                            animate: false,
                          ),
                          title: Text(bot.name, style: t.bodyMedium),
                          trailing: Switch(
                            value: group.accounts.first.botIds.contains(bot.id),
                            onChanged: (v) => _toggleSingleAccountBot(
                              group.accounts.first,
                              bot.id,
                              v,
                            ),
                          ),
                        )
                      else
                        ListTile(
                          key: Key('botAccess_${bot.id}'),
                          leading: BotAvatar(
                            name: bot.name,
                            avatar: bot.avatarUrl,
                            size: 34,
                            animate: false,
                          ),
                          title: Text(bot.name, style: t.bodyMedium),
                          subtitle: Text(
                            _botAccessSummary(group.accounts, bot.id),
                            style: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                          trailing: Icon(
                            LucideIcons.chevronRightDir,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                          onTap: () => _openBotAccountAccess(group, bot),
                        ),
                  ],
                ),
              ],

              // 4. App-filtered Tool permissions (collapsed by default)
              if (allTools.isNotEmpty) ...[
                const SizedBox(height: AppSpace.lg),
                AdvancedSection(
                  id: 'app-tools-${group.key}',
                  summary: '${l10n.toolPermissions} (${allTools.length})',
                  children: [
                    GroupedCard(
                      children: [
                        for (final tool in allTools)
                          ListTile(
                            dense: true,
                            title: Text(tool.name, style: t.bodySmall),
                            subtitle: tool.description.isNotEmpty
                                ? Text(
                                    tool.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                                  )
                                : null,
                          ),
                      ],
                    ),
                  ],
                ),
              ],

              const SizedBox(height: AppSpace.xl),

              // 5. Bottom disconnect footer
              Center(
                child: TextButton(
                  key: const Key('disconnectAppFooter'),
                  onPressed: () => group.accountCount == 1
                      ? _disconnectOne(group, group.accounts.first, shared)
                      : _disconnectAll(group),
                  style: TextButton.styleFrom(foregroundColor: colors.negative),
                  child: Text(
                    group.accountCount == 1
                        ? l10n.disconnect
                        : l10n.disconnectAllAccountsButton(group.accountCount),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<IntegrationToolsInner> _toolsForGroup(ConnectedAppGroup group) {
    final first = group.accounts.first;
    if (first.isHub && first.hub != null) {
      final tk = (first.toolkit ?? '').toLowerCase().replaceAll(RegExp(r'[^a-z0-9_]'), '_');
      if (tk.isEmpty) return const [];
      return first.hub!.tools
          .where((t) {
            final norm = t.name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9_]'), '_');
            return norm == tk || norm.startsWith('${tk}_');
          })
          .toList();
    }
    return first.direct?.tools ?? const [];
  }

  String _botAccessSummary(List<ConnectedAppAccount> accounts, String botId) {
    final allowed = [for (final a in accounts) if (a.botIds.contains(botId)) a];
    if (allowed.isEmpty) return 'No access';
    if (allowed.length == accounts.length) return 'All ${accounts.length} accounts';
    if (allowed.length == 1) return '${allowed.first.title(context.l10n)} only';
    return '${allowed.length} of ${accounts.length} accounts';
  }
}

class _AggregateStatusPill extends StatelessWidget {
  const _AggregateStatusPill({required this.group});
  final ConnectedAppGroup group;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final t = context.textTheme;
    final String label;
    final Color bg;
    final Color fg;
    if (group.errorCount > 0) {
      label = group.accountCount == 1
          ? 'Needs attention'
          : '${group.errorCount} needs attention';
      bg = colors.negative.withValues(alpha: 0.12);
      fg = colors.negative;
    } else if (group.hasReconnectRecommended) {
      label = 'Reconnect recommended';
      bg = colors.warning.withValues(alpha: 0.14);
      fg = colors.warning;
    } else if (group.accountCount >= 2) {
      label = '${group.accountCount} accounts';
      bg = scheme.surfaceContainerHighest;
      fg = scheme.onSurfaceVariant;
    } else {
      label = 'Ready';
      bg = colors.positive.withValues(alpha: 0.14);
      fg = colors.positive;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Text(label, style: t.labelSmall?.copyWith(color: fg)),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.account,
    required this.showDefaultBadge,
    required this.canSetDefault,
    required this.onRename,
    required this.onSetDefault,
    this.onReconnect,
    required this.onDisconnect,
  });

  final ConnectedAppAccount account;
  final bool showDefaultBadge;
  final bool canSetDefault;
  final VoidCallback onRename;
  final VoidCallback onSetDefault;
  final VoidCallback? onReconnect;
  final VoidCallback onDisconnect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final t = context.textTheme;
    final dotColor = account.hasError
        ? colors.negative
        : account.reconnectRecommended
            ? colors.warning
            : colors.positive;
    final subtitle = account.hasError
        ? l10n.statusNeedsAttention
        : account.reconnectRecommended
            ? (account.displaySubtitle != null
                ? '${account.displaySubtitle} · ${l10n.reconnect}'
                : l10n.reconnect)
            : (account.displaySubtitle ?? l10n.connectedBadge);

    return ListTile(
      key: Key('accountRow_${account.id}'),
      leading: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
      ),
      title: Row(
        children: [
          Flexible(
            child: Text(
              account.title(context.l10n),
              style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (showDefaultBadge) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(l10n.accountDefaultBadge, style: t.labelSmall?.copyWith(color: scheme.primary)),
            ),
          ],
        ],
      ),
      subtitle: Text(
        subtitle,
        style: t.bodySmall?.copyWith(
          color: account.hasError ? colors.negative : scheme.onSurfaceVariant,
        ),
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if ((account.hasError || account.reconnectRecommended) && onReconnect != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 4),
              child: FilledButton.tonal(
                onPressed: onReconnect,
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                child: Text(l10n.reconnect),
              ),
            ),
          PopupMenuButton<String>(
            key: Key('accountMenu_${account.id}'),
            icon: Icon(LucideIcons.ellipsis, size: 18, color: scheme.onSurfaceVariant),
            onSelected: (v) {
              switch (v) {
                case 'rename':
                  onRename();
                case 'default':
                  onSetDefault();
                case 'reconnect':
                  onReconnect?.call();
                case 'disconnect':
                  onDisconnect();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'rename', child: Text(l10n.accountRenameAction)),
              if (canSetDefault)
                PopupMenuItem(value: 'default', child: Text(l10n.accountSetDefaultAction)),
              if (onReconnect != null)
                PopupMenuItem(value: 'reconnect', child: Text(l10n.reconnect)),
              PopupMenuItem(
                value: 'disconnect',
                child: Text(l10n.disconnect, style: TextStyle(color: colors.negative)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RenameAccountSheet extends StatefulWidget {
  const _RenameAccountSheet({
    required this.initialLabel,
    this.identifier,
  });

  final String initialLabel;
  final String? identifier;

  @override
  State<_RenameAccountSheet> createState() => _RenameAccountSheetState();
}

class _RenameAccountSheetState extends State<_RenameAccountSheet> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialLabel);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final t = context.textTheme;
    final scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.md, AppSpace.lg, AppSpace.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.accountRenameTitle, style: t.titleMedium),
          if (widget.identifier != null && widget.identifier!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              widget.identifier!,
              style: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              for (final chip in _quickAccountLabels)
                ActionChip(
                  label: Text(chip),
                  onPressed: () {
                    setState(() => _controller.text = chip);
                  },
                ),
            ],
          ),
          const SizedBox(height: AppSpace.sm),
          TextField(
            key: const Key('renameAccountField'),
            controller: _controller,
            maxLength: 40,
            autofocus: true,
            keyboardType: TextInputType.text,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: l10n.accountLabelField,
              hintText: l10n.accountLabelHint,
            ),
            onSubmitted: (v) => Navigator.of(context).pop(v),
          ),
          const SizedBox(height: AppSpace.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.cancel),
              ),
              const SizedBox(width: AppSpace.xs),
              FilledButton(
                key: const Key('saveAccountLabel'),
                onPressed: () => Navigator.of(context).pop(_controller.text),
                child: Text(l10n.save),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Sheet for picking which accounts of a multi-account app a specific bot may access.
class BotAccountAccessSheet extends StatefulWidget {
  const BotAccountAccessSheet({
    super.key,
    required this.botName,
    required this.appName,
    required this.accounts,
    required this.initialSelectedIds,
  });

  final String botName;
  final String appName;
  final List<ConnectedAppAccount> accounts;
  final Set<String> initialSelectedIds;

  @override
  State<BotAccountAccessSheet> createState() => _BotAccountAccessSheetState();
}

class _BotAccountAccessSheetState extends State<BotAccountAccessSheet> {
  late Set<String> _selected = Set<String>.from(widget.initialSelectedIds);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final t = context.textTheme;
    final scheme = context.colorScheme;
    final allSelected = _selected.length == widget.accounts.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.md, AppSpace.lg, AppSpace.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${widget.botName} · ${widget.appName}', style: t.titleMedium),
          const SizedBox(height: 4),
          Text(
            l10n.botAccountAccessHelp(widget.appName, widget.botName),
            style: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpace.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.allAppAccountsToggle(widget.appName), style: t.bodyMedium),
            value: allSelected,
            onChanged: (v) {
              Haptic.select();
              setState(() {
                _selected = v ? {for (final a in widget.accounts) a.id} : <String>{};
              });
            },
          ),
          Divider(height: 1, color: scheme.outlineVariant),
          for (final a in widget.accounts)
            CheckboxListTile(
              key: Key('botAccountCheckbox_${a.id}'),
              contentPadding: EdgeInsets.zero,
              value: _selected.contains(a.id),
              title: Text(a.title(context.l10n), style: t.bodyMedium),
              subtitle: a.displaySubtitle != null
                  ? Text(
                      a.displaySubtitle!,
                      style: t.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                    )
                  : null,
              onChanged: (v) {
                Haptic.select();
                setState(() {
                  if (v == true) {
                    _selected.add(a.id);
                  } else {
                    _selected.remove(a.id);
                  }
                });
              },
            ),
          const SizedBox(height: AppSpace.sm),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              key: const Key('saveBotAccountAccess'),
              onPressed: () => Navigator.of(context).pop(_selected),
              child: Text(l10n.save),
            ),
          ),
        ],
      ),
    );
  }
}
