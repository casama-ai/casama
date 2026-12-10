import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../ui/app_card.dart';
import '../chat/widgets/cards/cards_demo_screen.dart';

/// A row in the owner-only admin console (Services → Advanced) that opens the A2UI Card Gallery,
/// which debug builds also have at `/debug/cards`. It draws sample data only, so release builds
/// show it to the instance owner without a route of its own.
class CardGalleryAdminTile extends StatelessWidget {
  const CardGalleryAdminTile({super.key});

  @override
  Widget build(BuildContext context) => GroupedTile(
    key: const Key('adminCardGallery'),
    icon: LucideIcons.layoutGrid,
    title: 'Card Gallery', // l10n-ok: owner-only admin tool
    subtitle: 'Every A2UI and live card the bots can show, with sample data.', // l10n-ok: owner-only admin tool
    onTap: () => Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const CardsDemoScreen())),
  );
}
