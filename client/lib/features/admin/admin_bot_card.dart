import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';

/// The admin bot setting (D-435); null on a server without it, so the card stays hidden.
final adminBotProvider = FutureProvider.autoDispose<AdminBotSetting?>(
  (ref) => ref
      .watch(backendProvider)
      .adminBot()
      .then<AdminBotSetting?>((s) => s, onError: (_) => null),
);

/// Admin → Security → Admin bot (D-435): turn on the one bot that may propose admin actions in the
/// owner's chat, and pick it from the current workspace's bots. Every action it proposes still
/// waits for the owner's approval; the server refuses a bot in a workspace with anyone who isn't
/// an instance owner.
class AdminBotCard extends ConsumerStatefulWidget {
  const AdminBotCard({super.key});

  @override
  ConsumerState<AdminBotCard> createState() => _AdminBotCardState();
}

class _AdminBotCardState extends ConsumerState<AdminBotCard> {
  bool _busy = false;

  Future<void> _save({required bool enabled, String? botId}) async {
    setState(() => _busy = true);
    final saved = await runGuarded(
      context,
      () =>
          ref.read(backendProvider).setAdminBot(enabled: enabled, botId: botId),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved == null) return;
    ref.invalidate(adminBotProvider);
    showSuccess(context, enabled ? 'Admin bot on' : 'Admin bot off');
  }

  @override
  Widget build(BuildContext context) {
    final setting = ref.watch(adminBotProvider).value;
    if (setting == null) return const SizedBox.shrink();
    final bots = ref.watch(botsProvider).value ?? const <Bot>[];
    Bot? chosen;
    for (final b in bots) {
      if (b.id == setting.botId) chosen = b;
    }
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Column(
      key: const Key('adminBotCard'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Admin bot'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile.adaptive(
                key: const Key('adminBotSwitch'),
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(LucideIcons.botMessageSquare),
                title: const Text('Run admin tasks from a chat'),
                subtitle: Text(
                  setting.available
                      ? 'One of your bots may propose admin actions in your chat. Each one waits for your approval here.'
                      : 'Set INSTANCE_ADMIN_EMAILS on the server first.',
                ),
                value: setting.enabled,
                onChanged:
                    _busy ||
                        !setting.available ||
                        (!setting.enabled &&
                            setting.botId == null &&
                            bots.isEmpty)
                    ? null
                    : (on) => _save(
                        enabled: on,
                        botId:
                            setting.botId ??
                            (bots.isEmpty ? null : bots.first.id),
                      ),
              ),
              if (setting.available) ...[
                const SizedBox(height: AppSpace.xs),
                DropdownButtonFormField<String>(
                  key: const Key('adminBotPicker'),
                  initialValue: chosen?.id,
                  decoration: InputDecoration(
                    labelText: 'Bot',
                    helperText: chosen == null && setting.botId != null
                        ? 'A bot in another workspace (${setting.botId}). Switch workspace to change it.'
                        : 'Its workspace must have only instance owners in it.',
                    helperMaxLines: 2,
                  ),
                  items: [
                    for (final b in bots)
                      DropdownMenuItem(
                        value: b.id,
                        child: Text(b.name, overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  onChanged: _busy
                      ? null
                      : (id) {
                          if (id != null && id != setting.botId) {
                            _save(enabled: setting.enabled, botId: id);
                          }
                        },
                ),
                if (bots.isEmpty) ...[
                  const SizedBox(height: AppSpace.xs),
                  Text(
                    'This workspace has no bots to choose from.',
                    style: muted,
                  ),
                ],
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
      ],
    );
  }
}
