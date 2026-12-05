import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/haptics.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/labeled_icon_button.dart';
import '../../ui/motion.dart';
import '../../ui/page.dart';

/// Capsule status indicator used in both the In-App Browser and VM Live View headers.
class LiveStatusBadge extends StatelessWidget {
  const LiveStatusBadge({
    super.key,
    required this.color,
    required this.label,
    this.glow = false,
    this.shimmer = false,
    this.onDark = false,
    this.tooltip,
  });

  final Color color;
  final String label;
  final bool glow;
  final bool shimmer;
  final bool onDark;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final text = onDark ? Colors.white : context.colorScheme.onSurface;
    final baseColor = shimmer
        ? (onDark ? Colors.white70 : context.colorScheme.onSurfaceVariant)
        : text;
    final style = context.textTheme.labelMedium?.copyWith(
      color: baseColor,
      fontWeight: FontWeight.w700,
    );
    Widget labelText = Text(
      label,
      style: style,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    if (shimmer) {
      labelText = Shimmer(
        color: text,
        band: 0.35,
        duration: const Duration(milliseconds: 1100),
        child: labelText,
      );
    }
    final pill = Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: onDark
            ? Colors.black.withValues(alpha: 0.55)
            : context.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(15),
        border: onDark ? Border.all(color: Colors.white24) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: glow
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.55),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
          ),
          const SizedBox(width: 6),
          labelText,
        ],
      ),
    );
    if (tooltip == null || tooltip!.isEmpty) return pill;
    return Tooltip(
      triggerMode: TooltipTriggerMode.tap,
      message: tooltip!,
      child: pill,
    );
  }
}

/// Shared browser navigation bar shown above the viewport whenever the person holds control
/// (or is browsing manually) in either the In-App Browser or the VM Live View.
class LiveBrowserToolbar extends StatelessWidget {
  const LiveBrowserToolbar({
    super.key,
    this.onBack,
    this.onForward,
    this.onReload,
    this.onStopLoading,
    this.loading = false,
    this.addressController,
    this.addressFocus,
    this.onAddressSubmitted,
    this.addressHint,
    this.onGoToUrl,
    this.goToUrlLabel,
    this.backKey,
    this.forwardKey,
    this.reloadKey,
    this.stopKey,
    this.addressKey,
    this.goToUrlKey,
  });

  final VoidCallback? onBack;
  final VoidCallback? onForward;
  final VoidCallback? onReload;
  final VoidCallback? onStopLoading;
  final bool loading;

  /// Inline editable address field (In-App Browser). When null, shows [onGoToUrl] pill (VM).
  final TextEditingController? addressController;
  final FocusNode? addressFocus;
  final ValueChanged<String>? onAddressSubmitted;
  final String? addressHint;

  /// Modal URL sheet trigger (VM Live View).
  final VoidCallback? onGoToUrl;
  final String? goToUrlLabel;

  final Key? backKey;
  final Key? forwardKey;
  final Key? reloadKey;
  final Key? stopKey;
  final Key? addressKey;
  final Key? goToUrlKey;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final hasInlineField = addressController != null;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(
          bottom: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      child: Row(
        children: [
          LabeledIconButton(
            key: backKey,
            label: l10n.appBrowserBack,
            visualDensity: VisualDensity.compact,
            icon: LucideIcons.arrowLeftDir,
            iconSize: 18,
            onPressed: onBack,
          ),
          LabeledIconButton(
            key: forwardKey,
            label: l10n.appBrowserForward,
            visualDensity: VisualDensity.compact,
            icon: LucideIcons.arrowRightDir,
            iconSize: 18,
            onPressed: onForward,
          ),
          LabeledIconButton(
            key: loading && stopKey != null ? stopKey : reloadKey,
            label: loading ? l10n.stop : l10n.appBrowserReload,
            visualDensity: VisualDensity.compact,
            icon: loading ? LucideIcons.x : LucideIcons.rotateCw,
            iconSize: 17,
            onPressed: loading ? (onStopLoading ?? onReload) : onReload,
          ),
          if (!hasInlineField && onStopLoading != null && !loading)
            LabeledIconButton(
              key: stopKey,
              label: l10n.stop,
              visualDensity: VisualDensity.compact,
              icon: LucideIcons.x,
              iconSize: 17,
              onPressed: onStopLoading,
            ),
          if (hasInlineField) ...[
            const SizedBox(width: 4),
            Expanded(
              child: TextField(
                key: addressKey,
                controller: addressController,
                focusNode: addressFocus,
                keyboardType: TextInputType.url,
                textDirection: TextDirection.ltr,
                textInputAction: TextInputAction.go,
                autocorrect: false,
                enableSuggestions: false,
                style: context.textTheme.bodySmall,
                decoration: InputDecoration(
                  hintText: addressHint ?? l10n.appBrowserAddress,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  filled: true,
                  fillColor: scheme.surfaceContainerHigh,
                  prefixIcon: const Icon(LucideIcons.globe, size: 15),
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: onAddressSubmitted,
              ),
            ),
            const SizedBox(width: 4),
          ] else if (onGoToUrl != null) ...[
            const Spacer(),
            Flexible(
              fit: FlexFit.loose,
              child: TextButton.icon(
                key: goToUrlKey,
                onPressed: onGoToUrl,
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                ),
                icon: const Icon(LucideIcons.globe, size: 16),
                label: Text(
                  goToUrlLabel ?? context.l10n.liveGoToUrl,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Unified bottom control dock shared by both [AppBrowserScreen]/[AppBrowserPanel]
/// and [LiveViewScreen] (full-screen, embedded, or floating in immersive landscape).
class LiveControlDock extends StatelessWidget {
  const LiveControlDock({
    super.key,
    required this.children,
    this.floating = false,
    this.compact = false,
  });

  final List<Widget> children;
  final bool floating;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final row = Row(children: children);
    if (floating) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 8, 8),
          decoration: BoxDecoration(
            color: scheme.surfaceContainer.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: scheme.outlineVariant.withValues(alpha: 0.5),
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 24,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: row,
        ),
      );
    }
    final gutter = compact ? AppSpace.sm : AppSpace.gutter;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(
          top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kPageMaxWidth),
            child: Padding(
              padding: EdgeInsets.fromLTRB(gutter, 10, gutter, 10),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: row,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Square quick-tool button on the left side of [LiveControlDock] while the person holds control.
class LiveDockToolButton extends StatelessWidget {
  const LiveDockToolButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.selected = false,
    this.onDark = false,
    this.compact = false,
    this.foregroundColor,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool selected;
  final bool onDark;
  final bool compact;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final side = compact ? 38.0 : 44.0;
    return Padding(
      padding: onDark
          ? const EdgeInsets.only(bottom: 8)
          : EdgeInsetsDirectional.only(end: compact ? 3 : 4),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed == null
            ? null
            : () {
                HapticsHelper.light();
                onPressed!();
              },
        isSelected: selected,
        style: IconButton.styleFrom(
          fixedSize: Size(side, side),
          minimumSize: Size(side, side),
          tapTargetSize: compact ? MaterialTapTargetSize.shrinkWrap : null,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(compact ? 12 : 14),
          ),
          backgroundColor: selected
              ? scheme.primary
              : (onDark
                    ? Colors.white.withValues(alpha: 0.12)
                    : scheme.surfaceContainerHighest),
          foregroundColor: selected
              ? scheme.onPrimary
              : (foregroundColor ?? (onDark ? Colors.white : scheme.onSurface)),
          disabledBackgroundColor: onDark
              ? Colors.white.withValues(alpha: 0.06)
              : null,
          disabledForegroundColor: onDark ? Colors.white38 : null,
        ),
        icon: Icon(
          icon,
          size: compact ? 18 : 20,
          semanticLabel: desktopSemanticLabel(context, tooltip),
        ),
      ),
    );
  }
}
