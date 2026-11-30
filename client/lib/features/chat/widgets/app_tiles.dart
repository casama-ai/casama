import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/analytics.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/calm_surface.dart';
import '../../../ui/motion.dart';
import '../../integrations/integrations_screen.dart' show hubAppsProvider;

/// The apps most people connect first, in the order shown (D-204). The server sends the gallery's
/// list with the catalog (D-372); this one is for older servers.
const starterAppIds = ['gmail', 'google_calendar', 'google_drive', 'notion', 'github', 'slack'];

/// One-tap tiles for the apps worth connecting first, shown in an empty chat until the bot has two
/// apps (D-204). An app the workspace already connected but this bot doesn't have yet is offered
/// as "add to this bot" (no new sign-in); one it already has is left out, and so is one connected
/// only through a hub such as Composio. Only apps that connect in one click on this server are
/// offered to connect. More opens the apps catalog directly, where a second account or any other app is added.
class ConnectAppTiles extends ConsumerWidget {
  const ConnectAppTiles({super.key, required this.botId, required this.botName, this.width});
  final String botId;
  final String botName;

  /// The width the tiles get, when the caller knows it. The empty chat does and must say so: it
  /// sizes itself by asking each child how tall it wants to be, and a LayoutBuilder can't answer
  /// that (a debug build throws; a release build counts the tiles as no height at all).
  final double? width;

  // Three lists load before it knows what to offer: it slides in rather than shoving the empty
  // chat's title and suggestions around.
  @override
  Widget build(BuildContext context, WidgetRef ref) => ShowHide(child: _tiles(context, ref));

  Widget? _tiles(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(appCatalogProvider).value;
    final integrations = ref.watch(integrationsProvider).value;
    final attached = ref.watch(botIntegrationIdsProvider(botId)).value;
    final hubApps = ref.watch(hubAppsProvider).value ?? const [];
    if (catalog == null || integrations == null || attached == null) return null;
    final hubConnected = {
      for (final h in hubApps)
        if (h.status == ProviderAccountStatusEnum.connected) ?h.app?.id,
    };
    final botApps = {
      for (final i in integrations)
        if (attached.contains(i.id)) ?i.appId,
    };
    if (botApps.isNotEmpty || hubConnected.isNotEmpty) return null;
    final scheme = context.colorScheme;
    final l10n = context.l10n;
    // Calm UI §5: "Connect your apps" is one quiet row shown only while the bot has no apps.
    return Padding(
      key: const Key('connectAppTiles'),
      padding: const EdgeInsets.only(top: AppSpace.md),
      child: CalmSheet(
        child: CalmRow(
          leading: Icon(LucideIcons.puzzle, size: 20, color: scheme.onSurfaceVariant),
          title: l10n.connectAppsTitle,
          subtitle: l10n.connectAppsHint,
          onTap: () async {
            unawaited(
              Analytics.capture(
                'connect_apps_opened',
                properties: {'source': 'empty_chat'},
              ),
            );
            await context.pushOnce('/settings/integrations');
            ref
              ..invalidate(integrationsProvider)
              ..invalidate(botIntegrationIdsProvider(botId));
          },
        ),
      ),
    );
  }
}
