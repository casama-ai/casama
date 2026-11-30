import 'package:material_ui/material_ui.dart';

/// The label an icon-only button gives screen readers: its words on the desktop, nothing elsewhere.
///
/// A plain `IconButton(tooltip: …)` puts its words in the semantics tooltip only. macOS VoiceOver
/// and System Events (and Windows UI Automation's Name) read a button's label, so the sidebar's
/// search and + buttons and the chat header's call button came out nameless on the Mac (the
/// customer's build 117 round, after N13). iOS and Android already read the tooltip, and would
/// say a label and the tooltip one after the other, so they get none.
String? desktopSemanticLabel(BuildContext context, String label) => switch (Theme.of(context).platform) {
  TargetPlatform.macOS || TargetPlatform.windows || TargetPlatform.linux => label,
  _ => null,
};

/// An icon-only button named for screen readers on every platform (see [desktopSemanticLabel]).
class LabeledIconButton extends StatelessWidget {
  const LabeledIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.tooltip,
    this.iconSize,
    this.iconColor,
    this.visualDensity,
    this.style,
  });

  final IconData icon;

  /// What a screen reader says: short, localized ("Search", "New bot").
  final String label;

  /// What shows on hover, when it says more than [label] (a keyboard shortcut). Defaults to [label].
  final String? tooltip;
  final VoidCallback? onPressed;
  final double? iconSize;
  final Color? iconColor;
  final VisualDensity? visualDensity;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip ?? label,
      onPressed: onPressed,
      iconSize: iconSize,
      visualDensity: visualDensity,
      style: style,
      icon: Icon(icon, size: iconSize, color: iconColor, semanticLabel: desktopSemanticLabel(context, label)),
    );
  }
}
