import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'motion.dart';
import 'server_reachability_bar.dart';
import 'shell_layout.dart';
import 'side_strip.dart';
import 'labeled_icon_button.dart';

/// Top bar for main screens: a bold title, an optional muted subtitle, and round icon actions.
///
/// Where the window has a side strip (an iPhone Duo, D-411) the Back button and the icon actions
/// go into the strip and only the title row stays here. Beside its list in a two-pane layout, a
/// page's first screen has no Back: it shows and hides the list instead.
class ShellHeader extends StatelessWidget implements PreferredSizeWidget {
  const ShellHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.subtitleShimmer = false,
    this.leading,
    this.titleLeading,
    this.titleTrailing,
    this.actions = const [],
    this.bottom,
    this.onTitleTap,
    this.titleTooltip,
    this.showBack,
    this.phoneFallback,
    this.titleShrinkToFit = false,
  });

  final String title;
  final String? subtitle;

  /// A status that's happening now (a bot working): the subtitle shimmers.
  final bool subtitleShimmer;

  /// Before the title, after the back button (an avatar, for example).
  final Widget? titleLeading;

  /// After the title (a chevron that says the title opens a menu, for example).
  final Widget? titleTrailing;

  /// Replaces the back button. The bare button: the header places it.
  final Widget? leading;
  final List<Widget> actions;
  final PreferredSizeWidget? bottom;
  final VoidCallback? onTitleTap;

  /// What tapping the title opens, said on hover: a bot's name in its chat header opens its
  /// profile, and on a computer it sits right beside the same name in the sidebar (a click meant
  /// for the sidebar opened the profile, the customer's build 108 round).
  final String? titleTooltip;

  /// Defaults to whether the route can pop.
  final bool? showBack;

  /// For screens opened from the chats rather than a tab (settings, the computer, search): on
  /// phones there is no tab bar to leave by, so the back button always shows and goes here when
  /// there is nothing to pop (a deep link).
  final String? phoneFallback;

  /// A title too long for its room first gets smaller, down to [minTitleScale] of its size, and
  /// only then is cut short (a bot's long name in a phone chat header).
  final bool titleShrinkToFit;

  static const double minTitleScale = 0.8;

  static const double toolbarHeight = 64;

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight + (bottom?.preferredSize.height ?? 0));

  Widget _title(BuildContext context) {
    final style = context.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, fontSize: 22, letterSpacing: -0.4, height: 1.15);
    Text text(TextStyle? s) => Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: s);
    if (!titleShrinkToFit || style == null) return text(style);
    return LayoutBuilder(
      builder: (context, box) {
        if (!box.hasBoundedWidth) return text(style);
        final painter = TextPainter(
          text: TextSpan(text: title, style: style),
          maxLines: 1,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        final wide = painter.width;
        painter.dispose();
        if (wide <= box.maxWidth) return text(style);
        final scale = (box.maxWidth / wide).clamp(minTitleScale, 1.0);
        // Whole points, so the name doesn't shimmer between sizes as the room changes slightly.
        return text(style.copyWith(fontSize: (22 * scale).floorToDouble(), letterSpacing: -0.4 * scale));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final routeCanPop = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    final shell = ShellLayout.maybeOf(context);
    // No rail or sidebar to leave by: the page needs its own way back. Inside a pane the width
    // says nothing, so the shell is asked.
    final phone = shell?.navInPage ?? AppBreakpoints.of(MediaQuery.sizeOf(context).width) == WindowSize.compact;
    final beside = shell != null && (shell.splitDetail || shell.pane == PaneRole.detail) && isDetailRoot(context);
    final canPop = !beside && (showBack ?? (routeCanPop || (phoneFallback != null && phone)));
    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _title(context),
        // Coming and going (a bot starts or stops working, or server reconnects on mobile) slides
        // within the fixed-height header instead of shifting anything below it.
        ServerReachabilityHeaderSlot(
          fallback: subtitle == null || subtitle!.isEmpty
              ? null
              : _SubtitleSwitcher(subtitle: subtitle!, shimmer: subtitleShimmer),
        ),
      ],
    );
    Widget title0 = Row(
      children: [
        if (titleLeading != null) ...[titleLeading!, const SizedBox(width: AppSpace.sm)],
        Flexible(child: titleBlock),
        if (titleTrailing != null) ...[const SizedBox(width: AppSpace.xs), titleTrailing!],
      ],
    );
    if (onTitleTap != null) {
      title0 = InkWell(
        onTap: onTitleTap,
        borderRadius: AppRadius.rowAll,
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), child: title0),
      );
      if (titleTooltip != null) title0 = Tooltip(message: titleTooltip, child: title0);
    }
    final Widget? lead = beside
        ? (shell.canToggleList ? const ListPaneToggle() : null)
        : leading ??
              (canPop
                  ? HeaderIconButton(
                      icon: LucideIcons.arrowLeftDir,
                      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                      onPressed: () {
                        final navigator = Navigator.of(context);
                        if (phoneFallback != null && !navigator.canPop()) {
                          GoRouter.of(context).go(phoneFallback!);
                        } else {
                          navigator.maybePop();
                        }
                      },
                    )
                  : null);
    final slot = StripSlot.of(context);
    final inRow = slot == null ? actions : [for (final a in actions) if (a is HeaderTextAction) a];
    final bar = AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: toolbarHeight,
      leadingWidth: 56,
      leading: slot != null || lead == null
          ? null
          : Padding(
              padding: const EdgeInsetsDirectional.only(start: 12),
              child: Center(child: lead),
            ),
      titleSpacing: slot == null && lead != null ? 4 : AppSpace.gutter,
      title: title0,
      actions: [...inRow, const SizedBox(width: 12)],
      bottom: bottom,
    );
    if (slot == null) return bar;
    return StripButtons(
      rect: slot,
      buttons: [?lead, for (final a in actions) if (a is! HeaderTextAction) a],
      child: bar,
    );
  }
}

/// A header action with words on it ("Save"). It stays in the title row when the icon actions
/// move to the side strip, as text buttons do in Apple's vertical bars.
class HeaderTextAction extends StatelessWidget {
  const HeaderTextAction({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// Two panes: hides the list so the open page has the whole window, and brings it back.
class ListPaneToggle extends ConsumerWidget {
  const ListPaneToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidden = ref.watch(splitExpandedProvider);
    final l10n = AppLocalizations.of(context);
    return HeaderIconButton(
      key: const Key('listPaneToggle'),
      icon: hidden ? LucideIcons.panelLeftOpenDir : LucideIcons.panelLeftCloseDir,
      tooltip: hidden ? l10n.showList : l10n.hideList,
      onPressed: ref.read(splitExpandedProvider.notifier).toggle,
    );
  }
}

/// 36px round icon button used in [ShellHeader].
class HeaderIconButton extends StatelessWidget {
  const HeaderIconButton({super.key, required this.icon, required this.tooltip, required this.onPressed, this.badge = false, this.selected = false, this.onLongPress});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Small accent dot (unseen items, active filter).
  final bool badge;

  /// Accent-tinted when its panel is open.
  final bool selected;

  /// A second action on a long press or a right click (a menu). The tooltip then shows on hover
  /// only, so it doesn't take the long press.
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final fill = context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest;
    final button = _headerButton(context, scheme, fill);
    final more = onLongPress;
    if (more == null) return button;
    return Tooltip(
      message: tooltip,
      triggerMode: TooltipTriggerMode.manual,
      child: GestureDetector(onLongPress: more, onSecondaryTap: more, child: button),
    );
  }

  Widget _headerButton(BuildContext context, ColorScheme scheme, Color fill) {
    // Inside a [HeaderButtonGroup] the capsule is the button's surface: no circle or ring of its own.
    final grouped = context.dependOnInheritedWidgetOfExactType<_HeaderGroupScope>() != null;
    final surface = grouped && !selected ? Colors.transparent : fill;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: grouped ? 0 : 3),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            tooltip: onLongPress == null ? tooltip : null,
            onPressed: onPressed,
            // Named on the desktop too, where readers go by label (build 117 leftovers).
            icon: Icon(icon, size: 20, semanticLabel: desktopSemanticLabel(context, tooltip)),
            style: IconButton.styleFrom(
              fixedSize: const Size(36, 36),
              minimumSize: const Size(36, 36),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: EdgeInsets.zero,
              backgroundColor: selected ? scheme.primary.withValues(alpha: 0.14) : surface,
              foregroundColor: selected ? scheme.primary : scheme.onSurface,
              disabledBackgroundColor: grouped ? Colors.transparent : fill.withValues(alpha: 0.5),
              side: grouped && !selected
                  ? BorderSide.none
                  : BorderSide(color: selected ? scheme.primary.withValues(alpha: 0.4) : context.appColors.hairline),
            ),
          ),
          if (badge)
            PositionedDirectional(
              top: 4,
              end: 4,
              child: IgnorePointer(
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: scheme.surface, width: 1.5),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Several [HeaderIconButton]s in one capsule, so a row of actions reads as one control and
/// takes less room than separate circles (the phone chat header: Call, New Topic, More).
class HeaderButtonGroup extends StatelessWidget {
  const HeaderButtonGroup({super.key, required this.children});

  final List<Widget> children;

  /// Whether [context] is inside a group: its buttons are 36 wide there, with no padding around them.
  static bool isInside(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_HeaderGroupScope>() != null;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final fill = context.isDark ? scheme.surfaceContainerHigh : scheme.surfaceContainer;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: fill,
          shape: const StadiumBorder(),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: _HeaderGroupScope(
            child: Row(mainAxisSize: MainAxisSize.min, spacing: 2, children: children),
          ),
        ),
      ),
    );
  }
}

class _HeaderGroupScope extends InheritedWidget {
  const _HeaderGroupScope({required super.child});

  @override
  bool updateShouldNotify(_HeaderGroupScope oldWidget) => false;
}

class _SubtitleSwitcher extends StatefulWidget {
  const _SubtitleSwitcher({required this.subtitle, required this.shimmer});

  final String subtitle;
  final bool shimmer;

  @override
  State<_SubtitleSwitcher> createState() => _SubtitleSwitcherState();
}

class _SubtitleSwitcherState extends State<_SubtitleSwitcher> {
  // Strictly monotonic so a quick A -> B -> A change inside the 180 ms fade never
  // puts two children with the same ValueKey into AnimatedSwitcher's Stack.
  int _generation = 0;

  @override
  void didUpdateWidget(covariant _SubtitleSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.subtitle != widget.subtitle || oldWidget.shimmer != widget.shimmer) {
      _generation++;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = Text(
      widget.subtitle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w500, height: 1.25),
    );
    return AnimatedSwitcher(
      duration: AppMotion.of(context, AppMotion.fast),
      child: KeyedSubtree(
        key: ValueKey(_generation),
        child: widget.shimmer
            ? Shimmer(color: scheme.onSurface, band: 0.35, duration: const Duration(milliseconds: 1100), child: text)
            : text,
      ),
    );
  }
}
