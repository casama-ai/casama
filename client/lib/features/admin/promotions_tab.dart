import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/segmented.dart';
import 'discounts_tab.dart';
import 'free_plans_tab.dart';
import 'resets_tab.dart';

/// Admin → Promotions (ADMIN-CONSOLE-V2-PLAN):
/// unifies Discount Codes, Free Plans, and Limit Resets under one Money section.
class PromotionsTab extends StatefulWidget {
  const PromotionsTab({super.key, this.initialSubTab});
  final String? initialSubTab;

  @override
  State<PromotionsTab> createState() => _PromotionsTabState();
}

class _PromotionsTabState extends State<PromotionsTab> {
  static const _tabs = ['discounts', 'free-plans', 'resets'];

  late String _sub = _tabs.contains(widget.initialSubTab) ? widget.initialSubTab! : 'discounts';

  @override
  void didUpdateWidget(PromotionsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSubTab != oldWidget.initialSubTab && _tabs.contains(widget.initialSubTab)) {
      setState(() => _sub = widget.initialSubTab!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpace.gutter, AppSpace.sm, AppSpace.gutter, 0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: AppSegmentedControl<String>(
                key: const Key('promotionsSubTabs'),
                values: _tabs,
                labels: {
                  'discounts': 'Discounts',
                  'free-plans': l10n.adminFreePlans,
                  'resets': l10n.adminResets,
                },
                groupValue: _sub,
                onValueChanged: (v) {
                  setState(() => _sub = v);
                  unawaited(Analytics.capture('admin_section_switched', properties: {'section': 'promotions', 'sub_tab': v}));
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: switch (_sub) {
            'free-plans' => const FreePlansTab(),
            'resets' => const ResetsTab(),
            _ => const DiscountsTab(),
          },
        ),
      ],
    );
  }
}
