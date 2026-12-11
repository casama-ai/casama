import 'dart:async';

import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/calm_surface.dart';
import '../../ui/form_sheet.dart';
import '../../ui/labeled_icon_button.dart';
import '../../ui/motion.dart';
import '../../ui/open_app_or_store.dart';
import '../welcome/first_value_gate.dart';
import 'other_devices_sheet.dart';

const _desktopPlatforms = {'macos', 'windows', 'linux'};
const _mobilePlatforms = {'ios', 'android'};
const _homebrewInstallCmd = 'brew install --cask stackwares/tap/casama';

/// Testable override for [kIsWeb] in web-to-native discovery widgets.
final webNativeIsWebProvider = Provider<bool>((ref) => kIsWeb);

/// Testable override for [defaultTargetPlatform] in web-to-native discovery widgets.
final webNativePlatformProvider = Provider<TargetPlatform>(
  (ref) => defaultTargetPlatform,
);

/// Testable URL opener override for web-to-native discovery widgets.
final webNativeUrlOpenerProvider = Provider<Future<void> Function(Uri url)>(
  (ref) =>
      (url) async {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      },
);

/// Opens the phone app from the mobile web app, or its download page when it isn't installed.
/// Gets the app link and the download link; testable override.
final webOpenAppOrStoreProvider =
    Provider<void Function({required Uri appUrl, required Uri storeUrl})>(
      (ref) =>
          ({required appUrl, required storeUrl}) {
            if (!openAppOrStore(
              appUrl: appUrl.toString(),
              storeUrl: storeUrl.toString(),
            )) {
              unawaited(
                launchUrl(storeUrl, mode: LaunchMode.externalApplication),
              );
            }
          },
    );

/// The link that opens the installed phone app at its home, from a mobile browser. Android gets an
/// `intent:` link so Chrome opens the app, or goes to [storeUrl] by itself when it isn't installed;
/// iOS gets `casama://app/`, and [openAppOrStore] goes to [storeUrl] when nothing opened.
Uri webOpenInAppUri(TargetPlatform platform, Uri storeUrl) =>
    platform == TargetPlatform.android
    ? Uri.parse(
        'intent://app/#Intent;scheme=casama;package=ai.casama.app;'
        'S.browser_fallback_url=${Uri.encodeComponent(storeUrl.toString())};end',
      )
    : Uri.parse('casama://app/');

/// Platform-specific metadata for the current web host OS (WEB-TO-NATIVE-AND-EMAILS-PLAN §5.1).
class WebHostPlatformSpec {
  const WebHostPlatformSpec({
    required this.hostOs,
    required this.osLabel,
    required this.isDesktop,
    required this.icon,
    required this.primaryUrl,
    required this.primaryButtonLabel,
    required this.cardEligible,
    this.sidebarLabel,
    this.secondaryLabel,
    this.secondaryUrl,
    this.homebrewCommand,
  });

  /// Matches `host_os` and `target_platform` in `packages/contracts/analytics/catalog.json`.
  final String hostOs;
  final String osLabel;
  final bool isDesktop;
  final IconData icon;
  final Uri primaryUrl;
  final String primaryButtonLabel;
  final bool cardEligible;
  final String? sidebarLabel;
  final String? secondaryLabel;
  final Uri? secondaryUrl;
  final String? homebrewCommand;
}

Uri _webUtmUri(String path, String content) => Uri.parse(
  'https://casama.ai$path?utm_source=web_app&utm_medium=in_app&utm_campaign=web_to_native&utm_content=$content',
);

/// Resolves the web host OS into a native-app install spec, or null when not on web / unsupported.
WebHostPlatformSpec? webHostPlatformSpec({
  required AppLocalizations l10n,
  required TargetPlatform platform,
  required bool isWeb,
  bool iosAppStoreLive = false,
  bool iosTestflightPrompt = false,
}) {
  if (!isWeb) return null;
  return switch (platform) {
    TargetPlatform.macOS => WebHostPlatformSpec(
      hostOs: 'macos',
      osLabel: 'Mac', // l10n-ok: platform name
      isDesktop: true,
      icon: LucideIcons.laptop,
      primaryUrl: _webUtmUri('/get/mac-dmg', 'mac'),
      primaryButtonLabel: l10n.webGetAppDownloadMac,
      sidebarLabel: l10n.webGetAppSidebarMac,
      secondaryLabel: l10n.webGetAppSecondaryHomebrew,
      homebrewCommand: _homebrewInstallCmd,
      cardEligible: true,
    ),
    TargetPlatform.windows => WebHostPlatformSpec(
      hostOs: 'windows',
      osLabel: 'Windows',
      isDesktop: true,
      icon: LucideIcons.monitor,
      primaryUrl: _webUtmUri('/get/windows', 'windows'),
      primaryButtonLabel: l10n.webGetAppDownloadWindows,
      sidebarLabel: l10n.webGetAppSidebarWindows,
      secondaryLabel: l10n.webGetAppSecondaryWindowsInstaller,
      secondaryUrl: _webUtmUri('/get/windows-installer', 'windows_installer'),
      cardEligible: true,
    ),
    TargetPlatform.linux => WebHostPlatformSpec(
      hostOs: 'linux',
      osLabel: 'Linux',
      isDesktop: true,
      icon: LucideIcons.terminal,
      primaryUrl: _webUtmUri('/get/linux', 'linux'),
      primaryButtonLabel: l10n.webGetAppDownloadLinux,
      sidebarLabel: l10n.webGetAppSidebarLinux,
      secondaryLabel: l10n.webGetAppSecondarySnap,
      secondaryUrl: Uri.parse('https://snapcraft.io/casama'),
      cardEligible: true,
    ),
    TargetPlatform.android => WebHostPlatformSpec(
      hostOs: 'android',
      osLabel: 'Android', // l10n-ok: platform name
      isDesktop: false,
      icon: LucideIcons.smartphone,
      primaryUrl: _webUtmUri('/get/android', 'android'),
      primaryButtonLabel: l10n.webGetAppDownloadAndroid,
      cardEligible: true,
    ),
    TargetPlatform.iOS => WebHostPlatformSpec(
      hostOs: 'ios',
      osLabel: 'iPhone', // l10n-ok: platform name
      isDesktop: false,
      icon: LucideIcons.smartphone,
      primaryUrl: _webUtmUri('/get/ios', 'ios'),
      primaryButtonLabel: iosAppStoreLive
          ? l10n.webGetAppDownloadIosStore
          : l10n.webGetAppDownloadIosBeta,
      cardEligible: iosAppStoreLive || iosTestflightPrompt,
    ),
    _ => null,
  };
}

/// Platforms this signed-in account has opened Casama on (`devices` ∪ `chat_focus`).
final accountPlatformsProvider = FutureProvider.autoDispose<Set<String>>((
  ref,
) async {
  if (!ref.watch(webNativeIsWebProvider)) return const <String>{};
  if (ref.watch(signedInProvider).value != true) return const <String>{};
  try {
    return await ref.watch(backendProvider).accountDevicePlatforms();
  } catch (_) {
    return const <String>{};
  }
});

String? _currentUserId(Ref ref) {
  try {
    return ref.read(backendProvider).userId;
  } catch (_) {
    return null;
  }
}

class _ScopedBoolPrefNotifier extends Notifier<bool> {
  _ScopedBoolPrefNotifier(this._prefix);

  final String _prefix;

  @override
  bool build() {
    ref.watch(signedInProvider);
    final uid = _currentUserId(ref);
    if (uid != null) unawaited(_load(uid));
    return false;
  }

  Future<void> _load(String uid) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!ref.mounted || _currentUserId(ref) != uid) return;
      final saved = prefs.getBool('$_prefix$uid') ?? false;
      if (saved) state = true;
    } catch (_) {}
  }

  Future<void> dismiss() async {
    state = true;
    final uid = _currentUserId(ref);
    if (uid == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('$_prefix$uid', true);
    } catch (_) {}
  }
}

final webNativeSidebarHiddenProvider =
    NotifierProvider<_ScopedBoolPrefNotifier, bool>(
      () => _ScopedBoolPrefNotifier('casama.web_native_sidebar_hidden_v1_'),
    );

final webNativeCardDismissedProvider =
    NotifierProvider<_ScopedBoolPrefNotifier, bool>(
      () => _ScopedBoolPrefNotifier('casama.web_native_card_dismissed_v1_'),
    );

final webOpenInAppDismissedProvider =
    NotifierProvider<_ScopedBoolPrefNotifier, bool>(
      () => _ScopedBoolPrefNotifier('casama.web_open_in_app_dismissed_v1_'),
    );

bool _hasDesktop(Set<String> platforms) =>
    platforms.any(_desktopPlatforms.contains);

bool _hasMobile(Set<String> platforms) =>
    platforms.any(_mobilePlatforms.contains);

/// Whether the quiet desktop-web sidebar/rail "Get OS app" affordance should show.
final webNativeSidebarVisibleProvider = Provider.autoDispose<bool>((ref) {
  if (!ref.watch(webNativeIsWebProvider)) return false;
  final platform = ref.watch(webNativePlatformProvider);
  if (!const {
    TargetPlatform.macOS,
    TargetPlatform.windows,
    TargetPlatform.linux,
  }.contains(platform)) {
    return false;
  }
  if (ref.watch(webNativeSidebarHiddenProvider)) return false;
  final platforms = ref.watch(accountPlatformsProvider);
  if (platforms.isLoading) return false;
  return !_hasDesktop(platforms.value ?? const <String>{});
});

/// Whether the earned post-value [WebNativeAppCard] should show (arbitrated ahead of Newsletter & StarterCrews).
final webNativeCardVisibleProvider = Provider.autoDispose<bool>((ref) {
  if (!ref.watch(webNativeIsWebProvider)) return false;
  if (ref.watch(webNativeCardDismissedProvider)) return false;
  if (FirstRunOverlayState.covered) return false;
  final platform = ref.watch(webNativePlatformProvider);
  final iosLive =
      ref.watch(remoteConfigProvider).value?.flags['ios_app_store_live'] ??
      false;
  final iosTf =
      ref
          .watch(remoteConfigProvider)
          .value
          ?.flags['web_ios_testflight_prompt'] ??
      false;
  final eligibleOs = switch (platform) {
    TargetPlatform.macOS ||
    TargetPlatform.windows ||
    TargetPlatform.linux ||
    TargetPlatform.android => true,
    TargetPlatform.iOS => iosLive || iosTf,
    _ => false,
  };
  if (!eligibleOs) return false;

  final milestones = ref.watch(onboardingMilestonesProvider);
  if (!milestones.loaded) return false;
  if (milestones.completedReplies < 2 && milestones.sessionCount < 2) {
    return false;
  }

  final platforms = ref.watch(accountPlatformsProvider);
  if (platforms.isLoading) return false;
  final seen = platforms.value ?? const <String>{};
  final isDesktop = const {
    TargetPlatform.macOS,
    TargetPlatform.windows,
    TargetPlatform.linux,
  }.contains(platform);
  if (isDesktop && _hasDesktop(seen)) return false;
  if (!isDesktop && _hasMobile(seen)) return false;
  return true;
});

/// Whether mobile-web users who already have the native mobile app should see a quiet "Open in app" bar.
final webOpenInAppVisibleProvider = Provider.autoDispose<bool>((ref) {
  if (!ref.watch(webNativeIsWebProvider)) return false;
  if (ref.watch(webOpenInAppDismissedProvider)) return false;
  final platform = ref.watch(webNativePlatformProvider);
  if (platform != TargetPlatform.android && platform != TargetPlatform.iOS) {
    return false;
  }
  final platforms = ref.watch(accountPlatformsProvider);
  if (platforms.isLoading) return false;
  return _hasMobile(platforms.value ?? const <String>{});
});

/// Opens the platform-tailored desktop web "Get Casama for OS" sheet.
Future<void> showWebGetAppSheet(
  BuildContext context, {
  String source = 'web_sidebar_rail',
  TargetPlatform? platformOverride,
  bool? isWebOverride,
  bool? iosAppStoreLiveOverride,
  Future<void> Function(Uri url)? onOpenUrl,
  VoidCallback? onHideSidebar,
}) {
  final platform = platformOverride ?? defaultTargetPlatform;
  final hostOs = switch (platform) {
    TargetPlatform.macOS => 'macos',
    TargetPlatform.windows => 'windows',
    TargetPlatform.linux => 'linux',
    TargetPlatform.android => 'android',
    TargetPlatform.iOS => 'ios',
    _ => 'unknown',
  };
  unawaited(
    Analytics.capture(
      'other_devices_opened',
      properties: {'source': source, 'host_os': hostOs},
    ),
  );
  return showAdaptiveSheet<void>(
    context: context,
    dialogMaxWidth: 460,
    builder: (_) => WebGetAppSheet(
      source: source,
      platformOverride: platformOverride,
      isWebOverride: isWebOverride,
      iosAppStoreLiveOverride: iosAppStoreLiveOverride,
      onOpenUrl: onOpenUrl,
      onHideSidebar: onHideSidebar,
    ),
  );
}

/// Platform-tailored sheet for desktop web users: OS hero + 1-click download + phone QR + all platforms.
class WebGetAppSheet extends ConsumerWidget {
  const WebGetAppSheet({
    super.key,
    this.source = 'web_sidebar_rail',
    this.platformOverride,
    this.isWebOverride,
    this.iosAppStoreLiveOverride,
    this.onOpenUrl,
    this.onHideSidebar,
  });

  final String source;
  final TargetPlatform? platformOverride;
  final bool? isWebOverride;
  final bool? iosAppStoreLiveOverride;
  final Future<void> Function(Uri url)? onOpenUrl;
  final VoidCallback? onHideSidebar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final bool isWeb = isWebOverride ?? ref.watch(webNativeIsWebProvider);
    final TargetPlatform platform =
        platformOverride ?? ref.watch(webNativePlatformProvider);
    final iosLive =
        iosAppStoreLiveOverride ??
        remoteFlag(ref, 'ios_app_store_live', fallback: false);
    final spec = webHostPlatformSpec(
      l10n: l10n,
      platform: platform,
      isWeb: isWeb,
      iosAppStoreLive: iosLive,
      iosTestflightPrompt: remoteFlag(
        ref,
        'web_ios_testflight_prompt',
        fallback: false,
      ),
    );
    if (spec == null) return const SizedBox.shrink();

    final Future<void> Function(Uri url) opener =
        onOpenUrl ?? ref.read(webNativeUrlOpenerProvider);
    Future<void> openTarget(Uri url, String targetPlatform) async {
      HapticsHelper.light();
      unawaited(
        Analytics.capture(
          'other_devices_link_clicked',
          properties: {
            'target_platform': targetPlatform,
            'source': source,
            'host_os': spec.hostOs,
          },
        ),
      );
      await opener(url);
    }

    final qrUrl = _webUtmUri('/download', 'qr');
    final perks = [
      (LucideIcons.bellRing, l10n.webGetAppPerkDock),
      (LucideIcons.globe, l10n.webGetAppPerkBrowser),
      (LucideIcons.cpu, l10n.webGetAppPerkComputer),
    ];

    return FormSheet(
      icon: spec.icon,
      title: l10n.webGetAppSheetTitle(spec.osLabel),
      subtitle: l10n.webGetAppSheetSubtitle,
      submitLabel: spec.primaryButtonLabel,
      submitKey: Key('webGetAppPrimary_${spec.hostOs}'),
      submitIcon: LucideIcons.download,
      cancelLabel: l10n.close,
      onSubmit: () => unawaited(openTarget(spec.primaryUrl, spec.hostOs)),
      children: [
        CalmSheet(
          padding: const EdgeInsets.all(AppSpace.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < perks.length; i++) ...[
                if (i > 0) const SizedBox(height: AppSpace.sm),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(perks[i].$1, size: 17, color: scheme.primary),
                    const SizedBox(width: AppSpace.sm),
                    Expanded(
                      child: Text(
                        perks[i].$2,
                        style: context.textTheme.bodyMedium?.copyWith(
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (spec.secondaryLabel != null) ...[
                const SizedBox(height: AppSpace.sm),
                Divider(height: 1, color: context.appColors.hairline),
                const SizedBox(height: AppSpace.xs),
                if (spec.homebrewCommand != null)
                  InkWell(
                    key: const Key('webGetAppCopyHomebrew'),
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      unawaited(
                        Clipboard.setData(
                          ClipboardData(text: spec.homebrewCommand!),
                        ),
                      );
                      unawaited(
                        Analytics.capture(
                          'other_devices_link_clicked',
                          properties: {
                            'target_platform': spec.hostOs,
                            'source': source,
                            'host_os': spec.hostOs,
                          },
                        ),
                      );
                      showSuccess(context, spec.homebrewCommand!);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.terminal,
                            size: 15,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpace.xs),
                          Expanded(
                            child: Text(
                              '${spec.secondaryLabel}: ${spec.homebrewCommand}',
                              style: context.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                                fontFamily: 'monospace',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(
                            LucideIcons.copy,
                            size: 14,
                            color: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  )
                else if (spec.secondaryUrl != null)
                  TextButton.icon(
                    key: const Key('webGetAppSecondaryLink'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () => unawaited(
                      openTarget(spec.secondaryUrl!, spec.hostOs),
                    ),
                    icon: const Icon(LucideIcons.externalLink, size: 15),
                    label: Text(spec.secondaryLabel!),
                  ),
              ],
            ],
          ),
        ),
        if (spec.isDesktop) ...[
          const SizedBox(height: AppSpace.md),
          CalmSheet(
            padding: const EdgeInsets.all(AppSpace.md),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRadius.tileAll,
                    border: Border.all(color: context.appColors.hairline),
                  ),
                  child: QrImageView(
                    key: const Key('webGetAppPhoneQr'),
                    data: qrUrl.toString(),
                    size: 88,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: AppSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.webGetAppPhoneQrTitle,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.webGetAppPhoneQrBody,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpace.sm),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpace.sm,
          runSpacing: AppSpace.xs,
          children: [
            TextButton.icon(
              key: const Key('webGetAppAllPlatforms'),
              onPressed: () {
                Navigator.of(context).pop();
                unawaited(
                  showOtherDevices(
                    context,
                    source: 'web_app_sheet',
                    iosAppStoreLive: iosLive,
                    onOpenUrl: onOpenUrl,
                  ),
                );
              },
              icon: const Icon(LucideIcons.monitorSmartphone, size: 16),
              label: Text(l10n.webGetAppAllPlatforms),
            ),
            if (spec.isDesktop && source == 'web_sidebar_rail')
              TextButton(
                key: const Key('webGetAppHideSidebar'),
                onPressed: () {
                  unawaited(
                    Analytics.capture(
                      'other_devices_dismissed',
                      properties: {
                        'surface': 'web_sidebar_rail',
                        'host_os': spec.hostOs,
                      },
                    ),
                  );
                  if (onHideSidebar != null) {
                    onHideSidebar!();
                  } else {
                    unawaited(
                      ref
                          .read(webNativeSidebarHiddenProvider.notifier)
                          .dismiss(),
                    );
                  }
                  Navigator.of(context).pop();
                },
                child: Text(
                  l10n.webGetAppHideSidebar,
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Quiet compact rail button shown on medium-width desktop web windows when no native desktop app is installed.
class WebRailGetAppButton extends ConsumerWidget {
  const WebRailGetAppButton({super.key, this.short = false});

  final bool short;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(webNativeSidebarVisibleProvider)) {
      return const SizedBox.shrink();
    }
    final spec = webHostPlatformSpec(
      l10n: context.l10n,
      platform: ref.watch(webNativePlatformProvider),
      isWeb: ref.watch(webNativeIsWebProvider),
      iosAppStoreLive: remoteFlag(ref, 'ios_app_store_live'),
    );
    if (spec == null) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: short ? 2 : 6),
      child: LabeledIconButton(
        key: const Key('railGetNativeApp'),
        label: context.l10n.webGetAppRailLabel,
        tooltip: spec.sidebarLabel ?? context.l10n.webGetAppRailLabel,
        icon: LucideIcons.download,
        iconColor: context.colorScheme.primary,
        visualDensity: short ? VisualDensity.compact : null,
        onPressed: () =>
            unawaited(showWebGetAppSheet(context, source: 'web_sidebar_rail')),
      ),
    );
  }
}

/// Quiet sidebar row shown on wide desktop web windows when no native desktop app is installed.
class WebSidebarGetAppItem extends ConsumerWidget {
  const WebSidebarGetAppItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(webNativeSidebarVisibleProvider)) {
      return const SizedBox.shrink();
    }
    final spec = webHostPlatformSpec(
      l10n: context.l10n,
      platform: ref.watch(webNativePlatformProvider),
      isWeb: ref.watch(webNativeIsWebProvider),
      iosAppStoreLive: remoteFlag(ref, 'ios_app_store_live'),
    );
    if (spec == null) return const SizedBox.shrink();
    final scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Material(
        color: scheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          key: const Key('sidebarGetNativeApp'),
          borderRadius: BorderRadius.circular(12),
          onTap: () => unawaited(
            showWebGetAppSheet(context, source: 'web_sidebar_rail'),
          ),
          child: SizedBox(
            height: 40,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(LucideIcons.download, size: 18, color: scheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      spec.sidebarLabel ?? context.l10n.webGetAppRailLabel,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: scheme.primary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Earned post-value non-modal card encouraging web-only users to try the native app for their OS.
class WebNativeAppCard extends ConsumerStatefulWidget {
  const WebNativeAppCard({super.key});

  @override
  ConsumerState<WebNativeAppCard> createState() => _WebNativeAppCardState();
}

class _WebNativeAppCardState extends ConsumerState<WebNativeAppCard> {
  var _shownLogged = false;

  @override
  Widget build(BuildContext context) {
    final visible = ref.watch(webNativeCardVisibleProvider);
    if (!visible) return const ShowHide(child: null);

    final l10n = context.l10n;
    final iosLive = remoteFlag(ref, 'ios_app_store_live');
    final spec = webHostPlatformSpec(
      l10n: l10n,
      platform: ref.watch(webNativePlatformProvider),
      isWeb: ref.watch(webNativeIsWebProvider),
      iosAppStoreLive: iosLive,
      iosTestflightPrompt: remoteFlag(ref, 'web_ios_testflight_prompt'),
    );
    if (spec == null || !spec.cardEligible) return const ShowHide(child: null);

    if (!_shownLogged) {
      _shownLogged = true;
      unawaited(
        Analytics.capture(
          'other_devices_card_shown',
          properties: {
            'surface': 'web_post_value_card',
            'host_os': spec.hostOs,
          },
        ),
      );
    }

    final scheme = context.colorScheme;
    final opener = ref.read(webNativeUrlOpenerProvider);

    void dismiss() {
      HapticsHelper.light();
      unawaited(
        Analytics.capture(
          'other_devices_dismissed',
          properties: {
            'surface': 'web_post_value_card',
            'host_os': spec.hostOs,
          },
        ),
      );
      unawaited(ref.read(webNativeCardDismissedProvider.notifier).dismiss());
    }

    return ShowHide(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.md,
          AppSpace.sm,
          AppSpace.md,
          AppSpace.sm,
        ),
        child: CalmSheet(
          key: const Key('webNativeAppCard'),
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpace.md,
            AppSpace.xs,
            AppSpace.xxs,
            AppSpace.xs,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(spec.icon, size: 18, color: scheme.primary),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Text(
                      l10n.webNativeCardTitle(spec.osLabel),
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const Key('webNativeAppCardClose'),
                    tooltip: l10n.close,
                    visualDensity: VisualDensity.compact,
                    onPressed: dismiss,
                    icon: Icon(
                      LucideIcons.x,
                      size: 18,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpace.sm),
                child: Text(
                  spec.isDesktop
                      ? l10n.webNativeCardDesktopBody
                      : l10n.webNativeCardMobileBody,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  end: AppSpace.xs,
                  top: AppSpace.xs,
                ),
                child: OverflowBar(
                  alignment: MainAxisAlignment.end,
                  overflowAlignment: OverflowBarAlignment.end,
                  overflowDirection: VerticalDirection.up,
                  spacing: AppSpace.xs,
                  overflowSpacing: AppSpace.xs,
                  children: [
                    if (spec.isDesktop)
                      TextButton(
                        key: const Key('webNativeAppCardAllDevices'),
                        onPressed: () => unawaited(
                          showOtherDevices(
                            context,
                            source: 'web_post_value_card',
                            iosAppStoreLive: iosLive,
                          ),
                        ),
                        child: Text(l10n.webNativeCardAllDevices),
                      ),
                    FilledButton.tonal(
                      key: const Key('webNativeAppCardPrimary'),
                      onPressed: () {
                        if (spec.isDesktop) {
                          unawaited(
                            showWebGetAppSheet(
                              context,
                              source: 'web_post_value_card',
                            ),
                          );
                        } else {
                          unawaited(
                            Analytics.capture(
                              'other_devices_link_clicked',
                              properties: {
                                'target_platform': spec.hostOs,
                                'source': 'web_post_value_card',
                                'host_os': spec.hostOs,
                              },
                            ),
                          );
                          unawaited(opener(spec.primaryUrl));
                        }
                      },
                      child: Text(
                        spec.isDesktop
                            ? l10n.webNativeCardPrimary(spec.osLabel)
                            : spec.primaryButtonLabel,
                      ),
                    ),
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

/// Compact 1-line bar for mobile-web users who already have the native Android/iOS app installed.
class WebOpenInAppBar extends ConsumerStatefulWidget {
  const WebOpenInAppBar({super.key});

  @override
  ConsumerState<WebOpenInAppBar> createState() => _WebOpenInAppBarState();
}

class _WebOpenInAppBarState extends ConsumerState<WebOpenInAppBar> {
  var _shownLogged = false;

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(webOpenInAppVisibleProvider)) {
      return const ShowHide(child: null);
    }
    final platform = ref.watch(webNativePlatformProvider);
    final hostOs = platform == TargetPlatform.iOS ? 'ios' : 'android';
    if (!_shownLogged) {
      _shownLogged = true;
      unawaited(
        Analytics.capture(
          'other_devices_card_shown',
          properties: {'surface': 'web_open_in_app', 'host_os': hostOs},
        ),
      );
    }
    final scheme = context.colorScheme;
    final openAppOrStore = ref.read(webOpenAppOrStoreProvider);
    final storeUrl = _webUtmUri('/get/$hostOs', 'open_in_app');
    return ShowHide(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.md,
          AppSpace.xs,
          AppSpace.md,
          AppSpace.xs,
        ),
        child: CalmSheet(
          key: const Key('webOpenInAppBar'),
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpace.md,
            4,
            AppSpace.xxs,
            4,
          ),
          child: Row(
            children: [
              Icon(LucideIcons.smartphone, size: 16, color: scheme.primary),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: InkWell(
                  key: const Key('webOpenInAppAction'),
                  onTap: () {
                    unawaited(
                      Analytics.capture(
                        'other_devices_link_clicked',
                        properties: {
                          'target_platform': 'open_in_app',
                          'source': 'web_open_in_app',
                          'host_os': hostOs,
                        },
                      ),
                    );
                    openAppOrStore(
                      appUrl: webOpenInAppUri(platform, storeUrl),
                      storeUrl: storeUrl,
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      context.l10n.webOpenInAppLabel,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                key: const Key('webOpenInAppClose'),
                tooltip: context.l10n.close,
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  unawaited(
                    Analytics.capture(
                      'other_devices_dismissed',
                      properties: {
                        'surface': 'web_open_in_app',
                        'host_os': hostOs,
                      },
                    ),
                  );
                  unawaited(
                    ref.read(webOpenInAppDismissedProvider.notifier).dismiss(),
                  );
                },
                icon: Icon(
                  LucideIcons.x,
                  size: 16,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Contextual native-app fallback button shown on web when browser notifications are blocked.
class WebNotificationsNativeFallback extends ConsumerWidget {
  const WebNotificationsNativeFallback({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWeb = ref.watch(webNativeIsWebProvider);
    if (!isWeb) return const SizedBox.shrink();
    final l10n = context.l10n;
    final iosLive = remoteFlag(ref, 'ios_app_store_live');
    final spec = webHostPlatformSpec(
      l10n: l10n,
      platform: ref.watch(webNativePlatformProvider),
      isWeb: isWeb,
      iosAppStoreLive: iosLive,
      iosTestflightPrompt: remoteFlag(ref, 'web_ios_testflight_prompt'),
    );
    if (spec == null || !spec.cardEligible) return const SizedBox.shrink();
    final opener = ref.read(webNativeUrlOpenerProvider);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.sm),
      child: FilledButton.tonalIcon(
        key: const Key('webNotificationsNativeFallback'),
        onPressed: () {
          if (spec.isDesktop) {
            unawaited(
              showWebGetAppSheet(context, source: 'web_contextual_nudge'),
            );
          } else {
            unawaited(
              Analytics.capture(
                'other_devices_link_clicked',
                properties: {
                  'target_platform': spec.hostOs,
                  'source': 'web_contextual_nudge',
                  'host_os': spec.hostOs,
                },
              ),
            );
            unawaited(opener(spec.primaryUrl));
          }
        },
        icon: Icon(spec.icon, size: 17),
        label: Text(l10n.webNotificationsNativeFallback(spec.osLabel)),
      ),
    );
  }
}
