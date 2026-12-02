import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/wallpaper.dart';
import 'glass.dart';

/// How a list or content region sits on the current background (docs/CALM-UI-PLAN.md §3 #4).
enum CalmContainer {
  /// Plain flat background: rows sit straight on it with no fill, border, or chevron.
  bare,

  /// Painted wallpaper (pattern, mesh, doodles, or photo): content sits inside one frosted sheet
  /// that starts under the header so the wallpaper still shows above and around it.
  sheet,
}

/// Decides whether the current background needs a single frosted sheet or bare rows.
abstract final class CalmSurface {
  static bool isPainted(WallpaperSpec? spec) {
    if (spec == null) return false;
    return spec.photo != null ||
        spec.pattern != WallpaperPattern.none ||
        spec.palette != WallpaperPalette.flat ||
        spec.mesh != null ||
        (spec.doodles != null && spec.doodles!.isNotEmpty);
  }

  /// Reads the active [WallpaperTheme] and returns [CalmContainer.sheet] when a painted wallpaper
  /// is visible behind list screens (`everywhere` is on), else [CalmContainer.bare].
  static CalmContainer of(BuildContext context) {
    final spec = Theme.of(context).extension<WallpaperTheme>()?.spec;
    if (spec != null && spec.everywhere && isPainted(spec)) {
      return CalmContainer.sheet;
    }
    return CalmContainer.bare;
  }

  static bool isSheet(BuildContext context) =>
      of(context) == CalmContainer.sheet;
}

/// Analytics count/position bucket matching `packages/contracts/analytics/catalog.json`.
String calmCountBucket(int n) {
  if (n <= 1) return '1';
  if (n <= 4) return '2-4';
  if (n <= 10) return '5-10';
  return '11+';
}

/// Wraps a list or content block in one frosted sheet over a painted wallpaper, or leaves it bare
/// on a plain background.
class CalmSheet extends StatelessWidget {
  const CalmSheet({
    super.key,
    required this.child,
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
    this.radius = AppRadius.card,
  });

  final Widget child;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final inner = padding == EdgeInsets.zero
        ? child
        : Padding(padding: padding, child: child);
    if (!CalmSurface.isSheet(context)) {
      return margin == EdgeInsets.zero
          ? inner
          : Padding(padding: margin, child: inner);
    }
    final br = BorderRadius.circular(radius);
    return Padding(
      padding: margin,
      child: ClipRRect(
        borderRadius: br,
        child: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: frostedDecoration(
              context,
              borderRadius: br,
              border: Border.all(color: context.appColors.hairline),
            ),
            child: inner,
          ),
        ),
      ),
    );
  }
}

/// Flat list of rows with subtle inset dividers: bare on plain backgrounds, inside one [CalmSheet]
/// over a wallpaper (docs/CALM-UI-PLAN.md §3, §6).
class CalmList extends StatelessWidget {
  const CalmList({
    super.key,
    required this.children,
    this.dividerIndent = 72,
    this.showDividers = true,
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
  });

  final List<Widget> children;
  final double dividerIndent;
  final bool showDividers;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final rows = children
        .where((w) => w is! SizedBox || w.child != null)
        .toList();
    if (rows.isEmpty) return const SizedBox.shrink();
    final hairline = context.appColors.hairline.withValues(alpha: 0.65);
    return CalmSheet(
      margin: margin,
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (showDividers && i > 0)
              Divider(
                height: 1,
                thickness: 0.5,
                indent: dividerIndent,
                color: hairline,
              ),
            rows[i],
          ],
        ],
      ),
    );
  }
}

/// A flat chat list row: avatar, name (weight 600), time on the right, 1-2 preview lines, and an
/// accent unread dot when unread. Selected rows use a `surfaceContainerHigh` fill, never an accent
/// border, and there is no card border or chevron (docs/CALM-UI-PLAN.md §4).
class ChatRow extends StatelessWidget {
  const ChatRow({
    super.key,
    required this.leading,
    required this.title,
    this.preview,
    this.previewKey,
    this.previewLines = 1,
    this.previewDimmed = false,
    this.time,
    this.timeKey,
    this.unread = false,
    this.selected = false,
    this.trailing,
    this.onTap,
    this.onLongPress,
  });

  final Widget leading;
  final String title;
  final String? preview;
  final Key? previewKey;
  final int previewLines;
  final bool previewDimmed;
  final String? time;
  final Key? timeKey;
  final bool unread;
  final bool selected;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final rowRadius = BorderRadius.circular(AppRadius.tile);
    return Material(
      color: selected ? scheme.surfaceContainerHigh : Colors.transparent,
      borderRadius: selected ? rowRadius : BorderRadius.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: selected ? rowRadius : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.md,
            vertical: 12,
          ),
          child: Row(
            crossAxisAlignment: previewLines > 1
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              leading,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.15,
                            ),
                          ),
                        ),
                        if (time != null && time!.isNotEmpty) ...[
                          const SizedBox(width: AppSpace.xs),
                          Flexible(
                            flex: 0,
                            child: Text(
                              time!,
                              key: timeKey,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                                fontFeatures: AppText.tabular,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (preview != null) ...[
                      const SizedBox(height: 3),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              preview!,
                              key: previewKey,
                              maxLines: previewLines,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant.withValues(
                                  alpha: previewDimmed ? 0.7 : 1,
                                ),
                                height: 1.25,
                              ),
                            ),
                          ),
                          if (unread) ...[
                            const SizedBox(width: AppSpace.xs),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ] else if (trailing != null) ...[
                            const SizedBox(width: AppSpace.xs),
                            trailing!,
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A compact flat row for non-chat list screens (Library, Tasks, Routines, Apps, Computers,
/// Members, etc.) following CALM-UI-PLAN §3 & §6.
class CalmRow extends StatelessWidget {
  const CalmRow({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.selected = false,
    this.onTap,
    this.onLongPress,
    this.padding,
  });

  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final rowRadius = BorderRadius.circular(AppRadius.tile);
    final effectivePadding = padding ??
        EdgeInsets.symmetric(
          horizontal: CalmSurface.isSheet(context) ? AppSpace.md : 0,
          vertical: 12,
        );
    return Material(
      color: selected ? scheme.surfaceContainerHigh : Colors.transparent,
      borderRadius: selected ? rowRadius : BorderRadius.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: selected ? rowRadius : null,
        child: Padding(
          padding: effectivePadding,
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 14)],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpace.sm),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
