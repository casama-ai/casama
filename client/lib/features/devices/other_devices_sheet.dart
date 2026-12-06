import 'dart:async';

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/distribution.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';

/// Canonical URLs used across non-restricted platforms.
final _webAppUrl = Uri.parse('https://app.casama.ai');
final _downloadPageUrl = Uri.parse('https://casama.ai/download');
final _playStoreUrl = Uri.parse(
  'https://play.google.com/store/apps/details?id=ai.casama.app',
);
final _msStoreUrl = Uri.parse('https://apps.microsoft.com/detail/9N433Z49THVD');
final _appleStoreUrl = Uri.parse('https://apps.apple.com/app/id6833509960');
final _iosRedirectUrl = Uri.parse('https://casama.ai/get/ios');
final _macDmgRedirectUrl = Uri.parse('https://casama.ai/get/mac-dmg');
final _linuxRedirectUrl = Uri.parse('https://casama.ai/get/linux');
final _chromeUrl = Uri.parse('https://casama.ai/get/chrome');
final _edgeUrl = Uri.parse('https://casama.ai/get/edge');
final _firefoxUrl = Uri.parse('https://casama.ai/get/firefox');

/// A single companion platform row inside [OtherDevicesSheet].
class OtherPlatformItem {
  const OtherPlatformItem({
    required this.analyticsPlatform,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.url,
  });

  /// Matches `other_devices_link_clicked.target_platform` in `catalog.json`.
  final String analyticsPlatform;
  final String title;
  final String subtitle;
  final IconData icon;

  /// External URL to open when tapped, or null for informational-only rows (e.g. Apple builds
  /// while `ios_app_store` is still in review).
  final Uri? url;
}

/// Whether this build must obey Apple App Store / Mac App Store platform-mention rules. The Setapp
/// build gets the same strict list: Setapp apps don't point members at other places to get the app.
bool isAppleStoreBuild({
  required TargetPlatform platform,
  required bool isWeb,
  required String distribution,
}) {
  if (isWeb) return false;
  if (platform == TargetPlatform.iOS) return true;
  return platform == TargetPlatform.macOS && (distribution == 'appstore' || distribution == 'setapp');
}

/// Whether this build is a restricted Android app-store build (Google Play, Galaxy Store or Amazon Appstore).
///
/// Uses [androidDistribution], where unset (`direct`) and `play` both normalize to `play`,
/// while `apk` and `foss` are direct Android builds.
bool isAndroidStoreBuild({
  required TargetPlatform platform,
  required bool isWeb,
  required String distribution,
}) {
  if (isWeb || platform != TargetPlatform.android) return false;
  return const {'play', 'galaxy', 'amazon'}.contains(androidDistribution(distribution));
}

/// Whether the sheet may show the `casama.ai/download` QR code + "All downloads" button.
bool allowDownloadPageLink({
  required TargetPlatform platform,
  required bool isWeb,
  required String distribution,
}) {
  if (isAppleStoreBuild(
    platform: platform,
    isWeb: isWeb,
    distribution: distribution,
  )) {
    return false;
  }
  if (isAndroidStoreBuild(
    platform: platform,
    isWeb: isWeb,
    distribution: distribution,
  )) {
    return false;
  }
  if (!isWeb &&
      platform == TargetPlatform.windows &&
      distribution == 'msstore') {
    return false;
  }
  return true;
}

/// Returns the strictly store-compliant list of other platforms for the current build
/// (CROSS-PLATFORM-DISCOVERY-PLAN §2 & §4.2).
List<OtherPlatformItem> allowedOtherPlatforms({
  required AppLocalizations l10n,
  required TargetPlatform platform,
  required bool isWeb,
  required String distribution,
  bool iosAppStoreLive = false,
}) {
  // 1. Apple App Store (iOS/iPadOS) & Mac App Store:
  //    Strictly Apple-ecosystem companions + web app only. Never mention Android, Google Play,
  //    Windows, Linux, Chrome/Edge/Firefox/Opera, direct DMG, or casama.ai/download.
  if (isAppleStoreBuild(
    platform: platform,
    isWeb: isWeb,
    distribution: distribution,
  )) {
    final appleUrl = iosAppStoreLive ? _appleStoreUrl : null;
    return [
      if (platform == TargetPlatform.iOS)
        OtherPlatformItem(
          analyticsPlatform: 'macos',
          title: l10n.otherDevicesItemMacTitle,
          subtitle: l10n.otherDevicesItemMacSubtitle,
          icon: LucideIcons.laptop,
          url: appleUrl,
        )
      else
        OtherPlatformItem(
          analyticsPlatform: 'ios',
          title: l10n.otherDevicesItemIosTitle,
          subtitle: l10n.otherDevicesItemIosSubtitle,
          icon: LucideIcons.smartphone,
          url: appleUrl,
        ),
      OtherPlatformItem(
        analyticsPlatform: 'watchos',
        title: l10n.otherDevicesItemAppleWatchTitle,
        subtitle: l10n.otherDevicesItemAppleWatchSubtitle,
        icon: LucideIcons.watch,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'safari',
        title: l10n.otherDevicesItemSafariTitle,
        subtitle: l10n.otherDevicesItemSafariSubtitle,
        icon: LucideIcons.compass,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'web',
        title: l10n.otherDevicesItemWebTitle,
        subtitle: l10n.otherDevicesItemWebSubtitle,
        icon: LucideIcons.globe,
        url: _webAppUrl,
      ),
    ];
  }

  // 2. Google Play & Galaxy Store (Android):
  //    No direct APK sideload links and no casama.ai/download page (which hosts APKs).
  if (isAndroidStoreBuild(
    platform: platform,
    isWeb: isWeb,
    distribution: distribution,
  )) {
    return [
      OtherPlatformItem(
        analyticsPlatform: 'wear_os',
        title: l10n.otherDevicesItemWearOsTitle,
        subtitle: l10n.otherDevicesItemWearOsSubtitle,
        icon: LucideIcons.watch,
        url: _playStoreUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'chrome',
        title: l10n.otherDevicesItemChromeTitle,
        subtitle: l10n.otherDevicesItemChromeSubtitle,
        icon: LucideIcons.globe,
        url: _chromeUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'edge',
        title: l10n.otherDevicesItemEdgeFirefoxTitle,
        subtitle: l10n.otherDevicesItemEdgeFirefoxSubtitle,
        icon: LucideIcons.puzzle,
        url: _edgeUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'windows',
        title: l10n.otherDevicesItemWindowsTitle,
        subtitle: l10n.otherDevicesItemWindowsSubtitle,
        icon: LucideIcons.monitor,
        url: _msStoreUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'macos',
        title: l10n.otherDevicesItemMacTitle,
        subtitle: l10n.otherDevicesItemMacSubtitle,
        icon: LucideIcons.laptop,
        url: _macDmgRedirectUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'linux',
        title: l10n.otherDevicesItemLinuxTitle,
        subtitle: l10n.otherDevicesItemLinuxSubtitle,
        icon: LucideIcons.terminal,
        url: _linuxRedirectUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'web',
        title: l10n.otherDevicesItemWebTitle,
        subtitle: l10n.otherDevicesItemWebSubtitle,
        icon: LucideIcons.externalLink,
        url: _webAppUrl,
      ),
    ];
  }

  // 3. Microsoft Store (Windows):
  //    No direct/unsigned Windows zip links and no casama.ai/download page (which hosts the zip).
  if (!isWeb &&
      platform == TargetPlatform.windows &&
      distribution == 'msstore') {
    return [
      OtherPlatformItem(
        analyticsPlatform: 'edge',
        title: l10n.otherDevicesItemEdgeTitle,
        subtitle: l10n.otherDevicesItemEdgeSubtitle,
        icon: LucideIcons.puzzle,
        url: _edgeUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'chrome',
        title: l10n.otherDevicesItemChromeTitle,
        subtitle: l10n.otherDevicesItemChromeSubtitle,
        icon: LucideIcons.globe,
        url: _chromeUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'firefox',
        title: l10n.otherDevicesItemFirefoxTitle,
        subtitle: l10n.otherDevicesItemFirefoxSubtitle,
        icon: LucideIcons.compass,
        url: _firefoxUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'android',
        title: l10n.otherDevicesItemAndroidTitle,
        subtitle: l10n.otherDevicesItemAndroidSubtitle,
        icon: LucideIcons.smartphone,
        url: _playStoreUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'ios',
        title: l10n.otherDevicesItemIosMacTitle,
        subtitle: l10n.otherDevicesItemIosMacSubtitle,
        icon: LucideIcons.laptop,
        url: iosAppStoreLive ? _appleStoreUrl : _iosRedirectUrl,
      ),
      OtherPlatformItem(
        analyticsPlatform: 'web',
        title: l10n.otherDevicesItemWebTitle,
        subtitle: l10n.otherDevicesItemWebSubtitle,
        icon: LucideIcons.externalLink,
        url: _webAppUrl,
      ),
    ];
  }

  // 4. Web app & direct desktop/Android builds (Mac DMG, Linux tarball/AppImage/Snap,
  //    Windows zip, Android apk/foss): all companion platforms + casama.ai/download.
  return [
    if (isWeb || platform != TargetPlatform.android)
      OtherPlatformItem(
        analyticsPlatform: 'android',
        title: l10n.otherDevicesItemAndroidTitle,
        subtitle: l10n.otherDevicesItemAndroidSubtitle,
        icon: LucideIcons.smartphone,
        url: _playStoreUrl,
      ),
    OtherPlatformItem(
      analyticsPlatform: 'ios',
      title: l10n.otherDevicesItemIosWatchTitle,
      subtitle: iosAppStoreLive
          ? l10n.otherDevicesItemIosAppStoreSubtitle
          : l10n.otherDevicesItemIosDownloadSubtitle,
      icon: LucideIcons.smartphone,
      url: iosAppStoreLive ? _appleStoreUrl : _downloadPageUrl,
    ),
    if (isWeb || platform != TargetPlatform.macOS)
      OtherPlatformItem(
        analyticsPlatform: 'macos',
        title: l10n.otherDevicesItemMacTitle,
        subtitle: l10n.otherDevicesItemMacSubtitle,
        icon: LucideIcons.laptop,
        url: _downloadPageUrl,
      ),
    if (isWeb || platform != TargetPlatform.windows)
      OtherPlatformItem(
        analyticsPlatform: 'windows',
        title: l10n.otherDevicesItemWindowsTitle,
        subtitle: l10n.otherDevicesItemWindowsSubtitle,
        icon: LucideIcons.monitor,
        url: _msStoreUrl,
      ),
    if (isWeb || platform != TargetPlatform.linux)
      OtherPlatformItem(
        analyticsPlatform: 'linux',
        title: l10n.otherDevicesItemLinuxTitle,
        subtitle: l10n.otherDevicesItemLinuxSubtitle,
        icon: LucideIcons.terminal,
        url: _downloadPageUrl,
      ),
    OtherPlatformItem(
      analyticsPlatform: 'chrome',
      title: l10n.otherDevicesItemChromeTitle,
      subtitle: l10n.otherDevicesItemChromeSubtitle,
      icon: LucideIcons.globe,
      url: _chromeUrl,
    ),
    OtherPlatformItem(
      analyticsPlatform: 'edge',
      title: l10n.otherDevicesItemEdgeFirefoxTitle,
      subtitle: l10n.otherDevicesItemEdgeFirefoxSubtitle,
      icon: LucideIcons.puzzle,
      url: _edgeUrl,
    ),
    if (!isWeb)
      OtherPlatformItem(
        analyticsPlatform: 'web',
        title: l10n.otherDevicesItemWebTitle,
        subtitle: l10n.otherDevicesItemWebSubtitle,
        icon: LucideIcons.externalLink,
        url: _webAppUrl,
      ),
  ];
}

/// Opens the store-compliant "Get Casama on other devices" sheet.
Future<void> showOtherDevices(
  BuildContext context, {
  String source = 'settings',
  TargetPlatform? platformOverride,
  bool? isWebOverride,
  String? distributionOverride,
  bool iosAppStoreLive = false,
  Future<void> Function(Uri url)? onOpenUrl,
}) {
  unawaited(
    Analytics.capture('other_devices_opened', properties: {'source': source}),
  );
  return showAdaptiveSheet<void>(
    context: context,
    dialogMaxWidth: 480,
    builder: (_) => OtherDevicesSheet(
      source: source,
      platformOverride: platformOverride,
      isWebOverride: isWebOverride,
      distributionOverride: distributionOverride,
      iosAppStoreLive: iosAppStoreLive,
      onOpenUrl: onOpenUrl,
    ),
  );
}

class OtherDevicesSheet extends StatelessWidget {
  const OtherDevicesSheet({
    super.key,
    this.source = 'settings',
    this.platformOverride,
    this.isWebOverride,
    this.distributionOverride,
    this.iosAppStoreLive = false,
    this.onOpenUrl,
  });

  final String source;
  final TargetPlatform? platformOverride;
  final bool? isWebOverride;
  final String? distributionOverride;
  final bool iosAppStoreLive;
  final Future<void> Function(Uri url)? onOpenUrl;

  Future<void> _open(Uri url, String targetPlatform) async {
    unawaited(
      Analytics.capture(
        'other_devices_link_clicked',
        properties: {'target_platform': targetPlatform, 'source': source},
      ),
    );
    final handler = onOpenUrl;
    if (handler != null) {
      await handler(url);
      return;
    }
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final platform = platformOverride ?? defaultTargetPlatform;
    final isWeb = isWebOverride ?? kIsWeb;
    final distribution = distributionOverride ?? kDistribution;
    final items = allowedOtherPlatforms(
      l10n: l10n,
      platform: platform,
      isWeb: isWeb,
      distribution: distribution,
      iosAppStoreLive: iosAppStoreLive,
    );
    final showQr = allowDownloadPageLink(
      platform: platform,
      isWeb: isWeb,
      distribution: distribution,
    );
    final scheme = Theme.of(context).colorScheme;

    return FormSheet(
      icon: LucideIcons.monitorSmartphone,
      title: l10n.otherDevicesTitle,
      subtitle: l10n.otherDevicesIntro,
      submitLabel: showQr ? l10n.otherDevicesAllDownloads : l10n.close,
      submitKey: Key(showQr ? 'otherDevicesAllDownloads' : 'otherDevicesClose'),
      submitIcon: showQr ? LucideIcons.download : null,
      cancelLabel: showQr ? l10n.close : null,
      onSubmit: showQr
          ? () => unawaited(_open(_downloadPageUrl, 'download_page'))
          : () => Navigator.of(context).maybePop(),
      children: [
        GroupedCard(
          children: [
            for (final item in items)
              GroupedTile(
                key: Key('otherDevice_${item.analyticsPlatform}'),
                icon: item.icon,
                title: item.title,
                subtitle: item.subtitle,
                trailing: item.url != null
                    ? Icon(
                        LucideIcons.externalLink,
                        size: 16,
                        color: scheme.onSurfaceVariant,
                      )
                    : const SizedBox.shrink(),
                onTap: item.url != null
                    ? () => unawaited(_open(item.url!, item.analyticsPlatform))
                    : null,
              ),
          ],
        ),
        if (showQr) ...[
          const SizedBox(height: AppSpace.lg),
          Center(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpace.sm),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRadius.tileAll,
                    border: Border.all(color: context.appColors.hairline),
                  ),
                  child: QrImageView(
                    data: _downloadPageUrl.toString(),
                    size: 132,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: AppSpace.xs),
                Text(
                  l10n.otherDevicesScanQr,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
