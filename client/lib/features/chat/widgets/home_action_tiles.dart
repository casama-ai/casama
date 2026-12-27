import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/analytics.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/app_card.dart';

/// Three high-intent first-screen action tiles on empty chat backed by Casama's causality-checked
/// pre-conversion data (CONVERSION-V2-PLAN Phase 4, D-702):
/// 1. Create & Edit (media/file studio — all zero-computer)
/// 2. Quick Ask (6.8% pre-conv)
/// 3. Connect an App (6.5% pre-conv, 80.2% Day-2 retention)
class HomeActionTiles extends ConsumerWidget {
  const HomeActionTiles({
    super.key,
    required this.onAsk,
    this.onQuickAsk,
    this.enabled = true,
  });

  final void Function(String prompt) onAsk;
  final VoidCallback? onQuickAsk;
  final bool enabled;

  void _openCreateStudio(BuildContext context) {
    Analytics.log('home_action_tapped', {
      'action': 'create_edit',
      'sub_action': 'open_studio',
    });
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => _CreateStudioSheet(
        onPick: (subAction, prompt) {
          Navigator.of(ctx).pop();
          Analytics.log('home_action_tapped', {
            'action': 'create_edit',
            'sub_action': subAction,
          });
          onAsk(prompt);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.colorScheme;
    return Padding(
      key: const Key('homeActionTiles'),
      padding: const EdgeInsets.only(bottom: AppSpace.sm),
      child: Row(
        children: [
          Expanded(
            child: _ActionTile(
              key: const Key('homeActionCreateEdit'),
              icon: LucideIcons.wandSparkles,
              label: 'Create & Edit',
              subtitle: 'Photo, page, slides',
              tint: scheme.primary,
              onTap: enabled ? () => _openCreateStudio(context) : null,
            ),
          ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: _ActionTile(
              key: const Key('homeActionQuickAsk'),
              icon: LucideIcons.zap,
              label: 'Quick Ask',
              subtitle: 'Fast direct answer',
              tint: scheme.tertiary,
              onTap: enabled
                  ? () {
                      Analytics.log('home_action_tapped', {
                        'action': 'quick_ask',
                        'sub_action': 'tile',
                      });
                      if (onQuickAsk != null) {
                        onQuickAsk!();
                      } else if (!kIsWeb) {
                        context.push('/quick-ask');
                      } else {
                        onAsk('Help me solve something quickly — ask me what I need.');
                      }
                    }
                  : null,
            ),
          ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: _ActionTile(
              key: const Key('homeActionConnectApp'),
              icon: LucideIcons.plug,
              label: 'Connect App',
              subtitle: 'Gmail, Drive, Slack',
              tint: scheme.secondary,
              onTap: enabled
                  ? () {
                      Analytics.log('home_action_tapped', {
                        'action': 'connect_app',
                        'sub_action': 'integrations',
                      });
                      context.push('/settings/integrations');
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    super.key,
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.tint,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final Color tint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return AppCard(
      onTap: onTap,
      borderColor: context.appColors.hairline,
      radius: AppRadius.tile,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: context.isDark ? 0.18 : 0.10),
              borderRadius: BorderRadius.circular(9),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 17, color: tint),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _CreateStudioSheet extends StatelessWidget {
  const _CreateStudioSheet({required this.onPick});

  final void Function(String subAction, String prompt) onPick;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final items = const <(String, IconData, String, String, String)>[
      (
        'image_generate_edit',
        LucideIcons.imagePlus,
        'Generate or Edit a Photo',
        'Create from text or attach a photo to restyle & edit',
        'Generate a clean, studio-lit visual for me — or tell me what photo I should attach to edit.',
      ),
      (
        'remove_bg',
        LucideIcons.eraser,
        'Remove Background',
        'Instant transparent cutout — no cloud computer needed',
        'I want to remove the background from a photo. Ask me to attach the photo and return a clean PNG.',
      ),
      (
        'website_page',
        LucideIcons.globe,
        'Build a Website Page',
        'Publish a live Casama Page URL in seconds',
        'Build and publish a clean one-page website for me as a live Casama Page. Ask me the topic and style first.',
      ),
      (
        'slides_pdf',
        LucideIcons.presentation,
        'Make Slides or a PDF',
        'Deck (.pptx), polished PDF report, or diagram',
        'Create a crisp slide deck or PDF document for me. Ask me the topic and audience.',
      ),
      (
        'video_pdf_edit',
        LucideIcons.film,
        'Edit a Video or PDF File',
        'Trim, compress, merge, extract tables, or convert',
        'I have a video, audio, or PDF file I want to edit or convert. Ask me to attach it and tell you what to do.',
      ),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.md, 0, AppSpace.md, AppSpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Create & Edit Studio',
              style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'Zero setup — runs right here and saves to your Library.',
              style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpace.sm),
            for (final item in items)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: context.isDark ? 0.16 : 0.09),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Icon(item.$2, size: 20, color: scheme.primary),
                ),
                title: Text(item.$3, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(item.$4),
                trailing: const Icon(LucideIcons.chevronRight, size: 18),
                onTap: () => onPick(item.$1, item.$5),
              ),
          ],
        ),
      ),
    );
  }
}
