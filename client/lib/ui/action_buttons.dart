import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

/// A card's or sheet's buttons, laid out cleanly on both phones and desktop windows.
///
/// On narrow phone cards, the main buttons ([actions], one or two, the main action last) share one
/// row in equal thumb-friendly widths (stacking full width when too tight), with quieter choices
/// ([extra], such as "Always" or "View Run") centered underneath.
///
/// On wider cards (tablets, desktop, and 440 px chat prompt cards), buttons size to their labels
/// on one clean row instead of stretching into wide pills: secondary/reject on the left, extra and
/// primary grouped on the right, wrapping gracefully without overflow on long translations.
class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key, required this.actions, this.extra = const []})
    : assert(actions.length > 0 && actions.length <= 2);

  final List<Widget> actions;
  final List<Widget> extra;

  /// The narrowest a button may get in the shared mobile row, at normal text size.
  static const double _minButtonWidth = 116;

  /// Interior width above which buttons switch from full-width mobile pills to content-sized
  /// desktop pills on a single row.
  static const double _wideRowWidth = 360;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth >= _wideRowWidth * scale) {
          return _buildWide(context);
        }
        return _buildCompact(box.maxWidth, scale);
      },
    );
  }

  Widget _buildWide(BuildContext context) {
    final theme = Theme.of(context);
    final compactStyle = const ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(72, 38)),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
    final textStyle = const ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(56, 38)),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );

    final Widget row;
    if (actions.length == 2) {
      row = Wrap(
        alignment: WrapAlignment.spaceBetween,
        runAlignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpace.sm,
        runSpacing: AppSpace.xs,
        children: [
          actions.first,
          Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [...extra, actions.last],
          ),
        ],
      );
    } else if (extra.isNotEmpty) {
      row = Wrap(
        alignment: WrapAlignment.spaceBetween,
        runAlignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpace.sm,
        runSpacing: AppSpace.xs,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: extra,
          ),
          actions.single,
        ],
      );
    } else {
      row = Wrap(
        alignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpace.xs,
        runSpacing: AppSpace.xs,
        children: actions,
      );
    }

    return Theme(
      data: theme.copyWith(
        filledButtonTheme: FilledButtonThemeData(
          style: compactStyle.merge(theme.filledButtonTheme.style),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: compactStyle.merge(theme.outlinedButtonTheme.style),
        ),
        textButtonTheme: TextButtonThemeData(
          style: textStyle.merge(theme.textButtonTheme.style),
        ),
      ),
      child: SizedBox(width: double.infinity, child: row),
    );
  }

  Widget _buildCompact(double maxWidth, double scale) {
    final count = actions.length;
    final each = (maxWidth - AppSpace.xs * (count - 1)) / count;
    final Widget main;
    if (count == 1 || each >= _minButtonWidth * scale) {
      main = Row(
        spacing: AppSpace.xs,
        children: [for (final a in actions) Expanded(child: a)],
      );
    } else {
      main = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpace.xs,
        children: actions.reversed.toList(),
      );
    }
    if (extra.isEmpty) return main;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        main,
        const SizedBox(height: AppSpace.xxs),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpace.xs,
          children: extra,
        ),
      ],
    );
  }
}
