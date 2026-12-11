import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';

/// How a chat's thread scrolls (D-686).
///
/// - [turns]: `package:turns`' TurnScrollView. The question you just sent pins at the top while
///   the reply streams in below it, what you are reading holds still, and a jump lands on the
///   exact message. The default.
/// - [classic]: the reversed list the chat used before, kept unchanged in `chat_screen.dart`
///   (every branch on `_turns` there) until the turns view is settled. Switched per device from
///   the admin console (Services, Advanced). Settling it means deleting one side's branches.
enum ChatScrollStyle {
  turns,
  classic;

  static ChatScrollStyle parse(String? s) => ChatScrollStyle.values.firstWhere((v) => v.name == s, orElse: () => ChatScrollStyleSetting.defaultStyle);
}

class ChatScrollStyleSetting extends Notifier<ChatScrollStyle> {
  static const _key = 'chat.scrollStyle';

  /// The style before anything is saved on the device. Tests written for the classic list set it
  /// to classic (test/flutter_test_config.dart); the turns tests set it back.
  static ChatScrollStyle defaultStyle = ChatScrollStyle.turns;

  @override
  ChatScrollStyle build() {
    SharedPreferences.getInstance()
        .then((p) {
          final saved = p.getString(_key);
          if (saved != null && ref.mounted) state = ChatScrollStyle.parse(saved);
        })
        .catchError((_) {});
    return defaultStyle;
  }

  Future<void> set(ChatScrollStyle style) async {
    if (style == state) return;
    Analytics.log('chat_scroll_style_changed', {'from': state.name, 'to': style.name});
    state = style;
    try {
      await (await SharedPreferences.getInstance()).setString(_key, style.name);
    } catch (_) {}
  }
}

final chatScrollStyleProvider = NotifierProvider<ChatScrollStyleSetting, ChatScrollStyle>(ChatScrollStyleSetting.new);
