import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import '../../ui/revealable.dart';
import 'channels_screen.dart';

const _whatsappAgentsFaqUrl = 'https://faq.whatsapp.com/1022679690578731/';

bool isWhatsAppAgentChannel(Channel c) =>
    c.kind == ChannelKind.whatsapp && c.config['mode'] == 'agent';

String whatsAppAgentStatusText(AppLocalizations l10n, Channel c) =>
    switch (c.pollStatus) {
      ChannelPollStatus.connected => l10n.whatsappAgentStatusConnected,
      ChannelPollStatus.invalidToken => l10n.whatsappAgentStatusInvalidKey,
      ChannelPollStatus.conflict => l10n.whatsappAgentStatusConflict,
      ChannelPollStatus.paused => l10n.whatsappAgentStatusPaused,
      ChannelPollStatus.waitingFirstMessage || null =>
        c.enabled ? l10n.whatsappAgentStatusWaiting : l10n.whatsappAgentStatusPaused,
    };

/// Quick-connect tile for WhatsApp Personal Agents (WHATSAPP-AGENT-PLAN) shown on Bot → Chat apps
/// alongside Telegram, Discord, and Slack.
class WhatsAppAgentTile extends ConsumerWidget {
  const WhatsAppAgentTile({
    super.key,
    required this.botId,
    required this.botName,
    required this.hasWhatsAppAgent,
  });

  final String botId;
  final String botName;
  final bool hasWhatsAppAgent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (hasWhatsAppAgent) return const SizedBox.shrink();
    final l10n = context.l10n;
    Future<void> connect() async {
      Analytics.log(
        'chat_app_connect_started',
        const {'channel': 'whatsapp', 'mode': 'agent'},
      );
      final created = await showAdaptiveSheet<Channel>(
        context: context,
        builder: (_) => WhatsAppAgentConnectSheet(botId: botId, botName: botName),
      );
      if (created != null) {
        ref.invalidate(channelsProvider(botId));
        if (context.mounted) {
          await showAdaptiveSheet<void>(
            context: context,
            builder: (_) => _WhatsAppAgentDoneSheet(botName: botName),
          );
        }
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: GroupedCard(
        children: [
          // The whole row connects, like the Telegram, Discord and Slack rows above it. A worded
          // button beside the subtitle overflowed a 375pt phone, worse at large text sizes.
          GroupedTile(
            key: const Key('whatsappAgentConnectTile'),
            icon: LucideIcons.messageCircle,
            title: l10n.whatsappAgentTitle,
            subtitle: l10n.whatsappAgentSubtitle(botName),
            onTap: connect,
            trailing: IconButton.filledTonal(
              key: const Key('whatsappAgentConnectButton'),
              tooltip: l10n.whatsappAgentConnect,
              onPressed: connect,
              icon: const Icon(LucideIcons.plus, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

/// 3-step guided connect sheet for WhatsApp Personal Agents (`api.whatsapp.com/agent/v1`).
class WhatsAppAgentConnectSheet extends ConsumerStatefulWidget {
  const WhatsAppAgentConnectSheet({
    super.key,
    required this.botId,
    required this.botName,
  });

  final String botId;
  final String botName;

  @override
  ConsumerState<WhatsAppAgentConnectSheet> createState() => _WhatsAppAgentConnectSheetState();
}

class _WhatsAppAgentConnectSheetState extends ConsumerState<WhatsAppAgentConnectSheet> {
  final _apiKey = TextEditingController();
  late final _name = TextEditingController(text: 'WhatsApp'); // l10n-ok: brand name, the default channel name
  var _busy = false;

  @override
  void dispose() {
    _apiKey.dispose();
    _name.dispose();
    super.dispose();
  }

  bool get _valid => _apiKey.text.trim().isNotEmpty && _name.text.trim().isNotEmpty;

  Future<void> _submit() async {
    setState(() => _busy = true);
    final created = await runGuarded(
      context,
      () => ref.read(backendProvider).createChannel(
        CreateChannelRequest(
          botId: widget.botId,
          kind: ChannelKind.whatsapp,
          name: _name.text.trim(),
          config: const {'mode': 'agent'},
          secrets: {'api_key': _apiKey.text.trim()},
          allowedSenders: const [],
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (created != null) Navigator.pop(context, created);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.messageCircle,
      title: l10n.whatsappAgentConnectTitle,
      subtitle: l10n.whatsappAgentConnectHelp,
      submitLabel: l10n.whatsappAgentConnect,
      submitKey: const Key('whatsappAgentSubmit'),
      onSubmit: !_valid || _busy ? null : _submit,
      children: [
        FormNote('${l10n.whatsappAgentStep1}\n${l10n.whatsappAgentStep2}\n${l10n.whatsappAgentStep3}'),
        Revealable(
          builder: (context, hidden, toggle) => TextField(
            key: const Key('whatsappAgentApiKey'),
            controller: _apiKey,
            obscureText: hidden,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: l10n.chApiKey,
              suffixIcon: toggle,
            ),
          ),
        ),
        TextField(
          key: const Key('whatsappAgentName'),
          controller: _name,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: l10n.botNameLabel),
        ),
        FormNote(l10n.whatsappAgentPrivacyNote, icon: LucideIcons.info),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            key: const Key('whatsappAgentFaqLink'),
            icon: const Icon(LucideIcons.externalLink, size: 16),
            label: Text(l10n.whatsappAgentLearnMore),
            onPressed: () => unawaited(
              launchUrl(
                Uri.parse(_whatsappAgentsFaqUrl),
                mode: LaunchMode.externalApplication,
                webOnlyWindowName: '_blank',
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WhatsAppAgentDoneSheet extends StatelessWidget {
  const _WhatsAppAgentDoneSheet({required this.botName});
  final String botName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.circleCheck,
      title: l10n.whatsappAgentConnectedTitle,
      subtitle: l10n.whatsappAgentConnectedBody(botName),
      submitLabel: l10n.close,
      onSubmit: () => Navigator.pop(context),
      children: const [],
    );
  }
}

/// 1-step key rotation sheet for an existing WhatsApp Personal Agent channel.
class WhatsAppAgentRotateKeySheet extends ConsumerStatefulWidget {
  const WhatsAppAgentRotateKeySheet({
    super.key,
    required this.botId,
    required this.channelId,
  });

  final String botId;
  final String channelId;

  @override
  ConsumerState<WhatsAppAgentRotateKeySheet> createState() => _WhatsAppAgentRotateKeySheetState();
}

class _WhatsAppAgentRotateKeySheetState extends ConsumerState<WhatsAppAgentRotateKeySheet> {
  final _apiKey = TextEditingController();
  var _busy = false;

  @override
  void dispose() {
    _apiKey.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _busy = true);
    final updated = await runGuarded(
      context,
      () => ref.read(backendProvider).updateChannel(
        widget.channelId,
        secrets: {'api_key': _apiKey.text.trim()},
      ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (updated != null) {
      ref.invalidate(channelsProvider(widget.botId));
      showSuccess(context, context.l10n.whatsappAgentKeyUpdated);
      Navigator.pop(context, updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.keyRound,
      title: l10n.whatsappAgentUpdateKey,
      subtitle: l10n.whatsappAgentUpdateKeyHelp,
      submitLabel: l10n.save,
      submitKey: const Key('whatsappAgentRotateSubmit'),
      onSubmit: _apiKey.text.trim().isEmpty || _busy ? null : _submit,
      children: [
        Revealable(
          builder: (context, hidden, toggle) => TextField(
            key: const Key('whatsappAgentRotateApiKey'),
            controller: _apiKey,
            obscureText: hidden,
            autocorrect: false,
            enableSuggestions: false,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: l10n.chApiKey,
              suffixIcon: toggle,
            ),
          ),
        ),
      ],
    );
  }
}
