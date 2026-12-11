import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../ui/app_card.dart';
import '../chat/chat_scroll_style.dart';

/// A row in the owner-only admin console (Services → Advanced) that switches how chats scroll on
/// this device (D-686): turns (the question pinned while its reply streams, the default) or the
/// classic reversed list, kept until one of them is chosen for good.
class ChatScrollAdminTile extends ConsumerWidget {
  const ChatScrollAdminTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final turns = ref.watch(chatScrollStyleProvider) == ChatScrollStyle.turns;
    void set(bool on) => ref.read(chatScrollStyleProvider.notifier).set(on ? ChatScrollStyle.turns : ChatScrollStyle.classic);
    return GroupedTile(
      key: const Key('adminChatScrollStyle'),
      icon: LucideIcons.messagesSquare,
      title: 'Pinned chat scrolling', // l10n-ok: owner-only admin tool
      subtitle: turns
          ? 'On: your question stays at the top while the reply streams in below (turns). This device only.' // l10n-ok: owner-only admin tool
          : 'Off: the classic list that follows the newest message. This device only.', // l10n-ok: owner-only admin tool
      onTap: () => set(!turns),
      trailing: Switch.adaptive(key: const Key('adminChatScrollSwitch'), value: turns, onChanged: set),
    );
  }
}
