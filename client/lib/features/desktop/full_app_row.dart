import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/widgets.dart';
import '../../ui/app_card.dart';

/// Where the full Linux app (AppImage, tar.gz) is downloaded.
final fullLinuxAppUrl = Uri.parse('https://casama.ai/get/linux');

/// Features the strict snap leaves out (D-643), as sent in `full_app_prompt_*` events.
enum FullAppFeature { companion, localServer }

extension on FullAppFeature {
  String get wire => switch (this) {
    FullAppFeature.companion => 'companion',
    FullAppFeature.localServer => 'local_server',
  };
}

/// Opens the full app's download page and records the tap.
Future<void> openFullLinuxApp(FullAppFeature feature, String source) async {
  Analytics.log('full_app_prompt_opened', {
    'feature': feature.wire,
    'source': source,
  });
  try {
    await launchUrl(fullLinuxAppUrl, mode: LaunchMode.externalApplication);
  } catch (_) {
    // No browser to hand the link to: nothing else to do from a row.
  }
}

/// Records that a full-app prompt was on screen, once per widget.
mixin FullAppPromptViewed<T extends StatefulWidget> on State<T> {
  FullAppFeature get feature;
  String get source;

  @override
  void initState() {
    super.initState();
    Analytics.log('full_app_prompt_viewed', {
      'feature': feature.wire,
      'source': source,
    });
  }
}

/// The strict snap's stand-in for a feature that needs the whole computer (STRICT-SNAP-PLAN §2):
/// the feature's own name, "Needs the full Linux app", and a tap that opens the download page.
class FullAppTile extends StatefulWidget {
  const FullAppTile({
    super.key,
    required this.feature,
    required this.source,
    required this.icon,
    required this.title,
  });

  final FullAppFeature feature;
  final String source;
  final IconData icon;
  final String title;

  @override
  State<FullAppTile> createState() => _FullAppTileState();
}

class _FullAppTileState extends State<FullAppTile> with FullAppPromptViewed {
  @override
  FullAppFeature get feature => widget.feature;
  @override
  String get source => widget.source;

  @override
  Widget build(BuildContext context) => GroupedTile(
    icon: widget.icon,
    title: widget.title,
    subtitle: context.l10n.fullAppNeeded,
    trailing: const Icon(LucideIcons.externalLink, size: 16),
    showChevron: false,
    onTap: () => openFullLinuxApp(widget.feature, widget.source),
  );
}

/// The same prompt as a text button, for the sign-in sheet.
class FullAppTextButton extends StatefulWidget {
  const FullAppTextButton({
    super.key,
    required this.feature,
    required this.source,
    required this.label,
  });

  final FullAppFeature feature;
  final String source;
  final String label;

  @override
  State<FullAppTextButton> createState() => _FullAppTextButtonState();
}

class _FullAppTextButtonState extends State<FullAppTextButton>
    with FullAppPromptViewed {
  @override
  FullAppFeature get feature => widget.feature;
  @override
  String get source => widget.source;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: context.l10n.fullAppNeeded,
    child: TextButton.icon(
      onPressed: () => openFullLinuxApp(widget.feature, widget.source),
      icon: const Icon(LucideIcons.externalLink, size: 16),
      label: Text('${widget.label} · ${context.l10n.fullAppNeededShort}'),
    ),
  );
}
