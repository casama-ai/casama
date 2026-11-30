import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import 'media_kind.dart';

/// Semantic accent color for a file type, shared by chat attachment cards and the preview top bar.
Color fileAccentFor(String name, Color fallback) {
  final ext = fileExtOf(name);
  if (presentationExts.contains(ext)) return const Color(0xFFD95B26);
  if (spreadsheetExts.contains(ext)) return const Color(0xFF1F8B4C);
  if (ext == 'pdf') return const Color(0xFFD93025);
  if (ext == 'doc' || ext == 'docx' || ext == 'odt' || ext == 'rtf' || ext == 'pages' || ext == 'epub') {
    return const Color(0xFF2563EB);
  }
  if (archiveExts.contains(ext)) return const Color(0xFF6B5CE7);
  if (databaseExts.contains(ext)) return const Color(0xFF0E7C94);
  if (emailExts.contains(ext)) return const Color(0xFF2563EB);
  if (notebookExts.contains(ext) || diffExts.contains(ext) || jsonExts.contains(ext)) {
    return const Color(0xFF7C3AED);
  }
  return fallback;
}

/// Compact Apple/Linear-style pill segmented switcher used inside file previewers.
class PreviewSegmentedControl<T> extends StatelessWidget {
  const PreviewSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  final List<({T value, String label, IconData? icon})> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      height: 30,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: context.appColors.hairline.withValues(alpha: 0.7),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final seg in segments)
            _SegmentItem<T>(
              value: seg.value,
              label: seg.label,
              icon: seg.icon,
              active: seg.value == selected,
              onTap: () {
                if (seg.value != selected) onChanged(seg.value);
              },
            ),
        ],
      ),
    );
  }
}

class _SegmentItem<T> extends StatelessWidget {
  const _SegmentItem({
    required this.value,
    required this.label,
    required this.active,
    required this.onTap,
    this.icon,
  });

  final T value;
  final String label;
  final IconData? icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.of(context, const Duration(milliseconds: 160)),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? scheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: context.isDark ? 0.28 : 0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 13.5,
                color: active ? scheme.onSurface : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: context.textTheme.labelMedium?.copyWith(
                fontSize: 12,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: active ? scheme.onSurface : scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
