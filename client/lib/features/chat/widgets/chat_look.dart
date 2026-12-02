import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';

/// One look for everything in a chat (D-256): filled bubbles with soft, even corners, and cards
/// (forms, requests, suggestions) in the same fill with a hairline edge. Opaque, so they read on any
/// wallpaper.
abstract final class ChatLook {
  /// Bubbles: the same radius on every corner, no tail.
  static const double bubbleRadius = 22;

  /// Cards and forms: clean, tactile corner radius.
  static const double cardRadius = 20;

  /// Widest a compact decision/ask/prompt card grows on large screens (aligned to the bot column).
  static const double compactCardMaxWidth = 440;

  /// Widest a data-rich A2UI card (drafts, tables, multi-step bundles, dashboards) grows.
  static const double richCardMaxWidth = 560;

  static const EdgeInsets bubblePadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 11,
  );
  static const EdgeInsets cardPadding = EdgeInsets.fromLTRB(18, 16, 18, 16);

  /// The bot's bubble and every card.
  static Color botFill(BuildContext context) =>
      context.colorScheme.surfaceContainerHigh;

  /// Your bubble: the accent, with its own text color.
  static Color userFill(BuildContext context) => context.colorScheme.primary;
  static Color userText(BuildContext context) => context.colorScheme.onPrimary;

  /// Fields and option rows inside a card: one step lighter than the card.
  static Color fieldFill(BuildContext context) =>
      context.colorScheme.surfaceContainerHighest;

  /// Left-aligns a chat card to the bot column and caps its width so it never stretches across
  /// wide desktop windows while still filling 100% on phones.
  static Widget constrain(
    Widget child, {
    double maxWidth = compactCardMaxWidth,
  }) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );

  static BoxDecoration card(BuildContext context, {bool quiet = false}) {
    return BoxDecoration(
      color: botFill(context),
      borderRadius: BorderRadius.circular(cardRadius),
      border: quiet ? null : Border.all(color: context.appColors.hairline),
    );
  }
}
