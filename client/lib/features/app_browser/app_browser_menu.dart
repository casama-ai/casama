import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart' show ShareParams, SharePlus;
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import 'app_browser_controller.dart';
import 'app_browser_flag.dart';
import 'app_browser_overlay_guard.dart';
import 'app_browser_prefs.dart';

/// Quick overflow menu (`···`) for the in-app browser (docs/APP-BROWSER-CONTROLS-PLAN.md §2.4).
Future<void> showAppBrowserQuickMenu(
  BuildContext context,
  WidgetRef ref,
  AppBrowserSession session,
  AppBrowserController browser, {
  VoidCallback? onFindInPage,
}) {
  final release = AppBrowserOverlayGuard.suppress();
  return showAdaptiveSheet<void>(
    context: context,
    builder: (ctx) => _AppBrowserQuickMenuSheet(
      parentContext: context,
      session: session,
      browser: browser,
      onFindInPage: onFindInPage,
    ),
  ).whenComplete(release);
}

/// Granular data clearing sheet for either a single [host] or all sites.
Future<void> showGranularClearDataSheet(
  BuildContext context,
  WidgetRef ref, {
  String? host,
  required String source,
}) {
  final release = AppBrowserOverlayGuard.suppress();
  return showAdaptiveSheet<void>(
    context: context,
    builder: (ctx) => _GranularClearSheet(
      parentContext: context,
      host: host,
      source: source,
    ),
  ).whenComplete(release);
}

class _AppBrowserQuickMenuSheet extends ConsumerWidget {
  const _AppBrowserQuickMenuSheet({
    required this.parentContext,
    required this.session,
    required this.browser,
    this.onFindInPage,
  });

  final BuildContext parentContext;
  final AppBrowserSession session;
  final AppBrowserController browser;
  final VoidCallback? onFindInPage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appBrowserPrefsProvider);
    final prefsNotifier = ref.read(appBrowserPrefsProvider.notifier);
    final url = session.url;
    final host = appBrowserHostOf(url);
    final desktopOn = prefs.effectiveDesktopMode(host);
    final zoom = prefs.effectivePageZoom(host);
    final zoomIndex = kAppBrowserZoomLevels.indexOf(zoom);
    final canZoomOut = zoomIndex > 0 || (zoomIndex < 0 && zoom > kAppBrowserZoomLevels.first);
    final canZoomIn =
        (zoomIndex >= 0 && zoomIndex < kAppBrowserZoomLevels.length - 1) ||
        (zoomIndex < 0 && zoom < kAppBrowserZoomLevels.last);

    Future<void> setZoom(int nextZoom) async {
      Haptic.select();
      if (host != null) {
        await prefsNotifier.updateSite(host, (s) => s.copyWith(pageZoom: nextZoom));
      } else {
        await prefsNotifier.update((p) => p.copyWith(pageZoom: nextZoom));
      }
      await browser.applyConfig(host: host);
      Analytics.log('app_browser_setting_changed', {
        'setting': 'zoom',
        'scope': host != null ? 'site' : 'global',
        'source': 'menu',
        'system': ?appBrowserSystem,
      });
    }

    Future<void> toggleDesktop(bool value) async {
      Haptic.toggle(value);
      if (host != null) {
        await prefsNotifier.updateSite(host, (s) => s.copyWith(desktopMode: value));
      } else {
        await prefsNotifier.update((p) => p.copyWith(desktopMode: value));
      }
      await browser.applyConfig(host: host);
      await browser.reload();
      Analytics.log('app_browser_setting_changed', {
        'setting': appBrowserIsDesktopApp ? 'mobile_mode' : 'desktop_mode',
        'scope': host != null ? 'site' : 'global',
        'source': 'menu',
        'system': ?appBrowserSystem,
      });
      if (context.mounted) Navigator.of(context).pop();
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.xs, AppSpace.md, AppSpace.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Navigation bar: Back, Forward, Reload / Stop
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton.filledTonal(
                  key: const Key('appBrowserMenuBack'),
                  tooltip: context.l10n.appBrowserBack,
                  onPressed: session.canGoBack
                      ? () {
                          Navigator.of(context).pop();
                          unawaited(browser.back());
                        }
                      : null,
                  icon: const Icon(LucideIcons.arrowLeftDir, size: 18),
                ),
                IconButton.filledTonal(
                  key: const Key('appBrowserMenuForward'),
                  tooltip: context.l10n.appBrowserForward,
                  onPressed: session.canGoForward
                      ? () {
                          Navigator.of(context).pop();
                          unawaited(browser.forward());
                        }
                      : null,
                  icon: const Icon(LucideIcons.arrowRightDir, size: 18),
                ),
                IconButton.filledTonal(
                  key: const Key('appBrowserMenuReload'),
                  tooltip: session.loading ? context.l10n.stop : context.l10n.appBrowserReload,
                  onPressed: url == null || url == 'about:blank'
                      ? null
                      : () {
                          Navigator.of(context).pop();
                          unawaited(session.loading ? browser.stopLoading() : browser.reload());
                        },
                  icon: Icon(session.loading ? LucideIcons.x : LucideIcons.rotateCw, size: 18),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.sm),
            const Divider(height: 1),
            // Phones ask for mobile sites unless this is on; desktop apps for desktop ones.
            if (appBrowserIsDesktopApp)
              SwitchListTile(
                key: const Key('appBrowserMenuMobile'),
                secondary: const Icon(LucideIcons.smartphone, size: 20),
                title: Text(context.l10n.appBrowserRequestMobileSite),
                subtitle: host != null ? Text(context.l10n.appBrowserRememberedFor(host)) : null,
                value: !desktopOn,
                onChanged: (v) => toggleDesktop(!v),
              )
            else
              SwitchListTile(
                key: const Key('appBrowserMenuDesktop'),
                secondary: const Icon(LucideIcons.monitor, size: 20),
                title: Text(context.l10n.appBrowserRequestDesktopSite),
                subtitle: host != null ? Text(context.l10n.appBrowserRememberedFor(host)) : null,
                value: desktopOn,
                onChanged: toggleDesktop,
              ),
            ListTile(
              leading: const Icon(LucideIcons.zoomIn, size: 20),
              title: Text(context.l10n.appBrowserPageZoom),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    key: const Key('appBrowserMenuZoomOut'),
                    tooltip: context.l10n.previewZoomOut,
                    onPressed: canZoomOut
                        ? () {
                            final idx = zoomIndex > 0 ? zoomIndex - 1 : 0;
                            unawaited(setZoom(kAppBrowserZoomLevels[idx]));
                          }
                        : null,
                    icon: const Icon(LucideIcons.minus, size: 18),
                  ),
                  Text('$zoom%', style: Theme.of(context).textTheme.labelLarge),
                  IconButton(
                    key: const Key('appBrowserMenuZoomIn'),
                    tooltip: context.l10n.previewZoomIn,
                    onPressed: canZoomIn
                        ? () {
                            final idx = zoomIndex >= 0 && zoomIndex < kAppBrowserZoomLevels.length - 1
                                ? zoomIndex + 1
                                : kAppBrowserZoomLevels.length - 1;
                            unawaited(setZoom(kAppBrowserZoomLevels[idx]));
                          }
                        : null,
                    icon: const Icon(LucideIcons.plus, size: 18),
                  ),
                ],
              ),
            ),
            if (onFindInPage != null && url != null && url != 'about:blank')
              ListTile(
                key: const Key('appBrowserMenuFindInPage'),
                leading: const Icon(LucideIcons.search, size: 20),
                title: Text(context.l10n.appBrowserFindInPageItem),
                onTap: () {
                  Navigator.of(context).pop();
                  Analytics.log('app_browser_menu_action', {
                    'action': 'find_in_page',
                    'system': ?appBrowserSystem,
                  });
                  onFindInPage!();
                },
              ),
            if (url != null && url != 'about:blank') ...[
              ListTile(
                key: const Key('appBrowserMenuCopyLink'),
                leading: const Icon(LucideIcons.copy, size: 20),
                title: Text(context.l10n.appBrowserCopyLink),
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: url));
                  Analytics.log('app_browser_menu_action', {
                    'action': 'copy_url',
                    'system': ?appBrowserSystem,
                  });
                  if (context.mounted) Navigator.of(context).pop();
                  if (parentContext.mounted) showMessage(parentContext, parentContext.l10n.appBrowserLinkCopied);
                },
              ),
              ListTile(
                key: const Key('appBrowserMenuShare'),
                leading: const Icon(LucideIcons.share2, size: 20),
                title: Text(context.l10n.appBrowserSharePage),
                onTap: () async {
                  final box = context.findRenderObject() as RenderBox?;
                  final origin = box != null && box.hasSize
                      ? box.localToGlobal(Offset.zero) & box.size
                      : const Rect.fromLTWH(0, 0, 1, 1);
                  Navigator.of(context).pop();
                  Analytics.log('app_browser_menu_action', {
                    'action': 'share',
                    'system': ?appBrowserSystem,
                  });
                  await SharePlus.instance.share(
                    ShareParams(text: url, sharePositionOrigin: origin),
                  );
                },
              ),
              ListTile(
                key: const Key('appBrowserMenuOpenExternal'),
                leading: const Icon(LucideIcons.externalLink, size: 20),
                title: Text(context.l10n.appBrowserOpenInSystemBrowser),
                onTap: () async {
                  Navigator.of(context).pop();
                  Analytics.log('app_browser_menu_action', {
                    'action': 'open_system_browser',
                    'system': ?appBrowserSystem,
                  });
                  final uri = Uri.tryParse(url);
                  if (uri != null) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
              ),
            ],
            if (host != null)
              ListTile(
                key: const Key('appBrowserMenuClearSite'),
                leading: const Icon(LucideIcons.eraser, size: 20),
                title: Text(context.l10n.appBrowserClearDataFor(host)),
                onTap: () {
                  Navigator.of(context).pop();
                  if (!parentContext.mounted) return;
                  unawaited(
                    showGranularClearDataSheet(
                      parentContext,
                      ref,
                      host: host,
                      source: 'menu',
                    ),
                  );
                },
              ),
            ListTile(
              key: const Key('appBrowserMenuSettings'),
              leading: const Icon(LucideIcons.slidersHorizontal, size: 20),
              title: Text(context.l10n.appBrowserSettingsItem),
              onTap: () {
                Navigator.of(context).pop();
                Analytics.log('app_browser_menu_action', {
                  'action': 'settings',
                  'system': ?appBrowserSystem,
                });
                if (parentContext.mounted) {
                  parentContext.push('/settings/phone-browser');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _GranularClearSheet extends ConsumerWidget {
  const _GranularClearSheet({
    required this.parentContext,
    required this.host,
    required this.source,
  });
  final BuildContext parentContext;
  final String? host;
  final String source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final browser = ref.read(appBrowserProvider.notifier);
    final label = host ?? 'all sites';

    Future<void> clear(String kinds, List<String> scopes, String doneMsg) async {
      Navigator.of(context).pop();
      if (!parentContext.mounted) return;
      var ok = false;
      await runGuarded(parentContext, () async {
        await browser.clearData(host: host, scopes: scopes);
        ok = true;
      });
      if (!ok) return;
      Analytics.log('app_browser_data_cleared', {
        'scope': host != null ? 'site' : 'all',
        'kinds': kinds,
        'source': source,
        'system': ?appBrowserSystem,
      });
      if (parentContext.mounted) showMessage(parentContext, doneMsg);
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.xs, AppSpace.md, AppSpace.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              host != null ? context.l10n.appBrowserClearDataForTitle(host!) : context.l10n.appBrowserClearBrowserData,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpace.xs),
            ListTile(
              key: const Key('clearBrowserCache'),
              leading: const Icon(LucideIcons.refreshCw, size: 20),
              title: Text(context.l10n.appBrowserClearCache),
              subtitle: Text(context.l10n.appBrowserClearCacheHelp),
              onTap: () => clear('cache', const ['cache'], 'Cleared cache for $label'),
            ),
            ListTile(
              key: const Key('clearBrowserCookies'),
              leading: const Icon(LucideIcons.cookie, size: 20),
              title: Text(context.l10n.appBrowserClearCookies),
              subtitle: Text(context.l10n.appBrowserClearCookiesHelp),
              onTap: () => clear('cookies', const ['cookies'], 'Cleared cookies for $label'),
            ),
            ListTile(
              key: const Key('clearBrowserStorage'),
              leading: const Icon(LucideIcons.database, size: 20),
              title: Text(context.l10n.appBrowserClearStorage),
              subtitle: Text(context.l10n.appBrowserClearStorageHelp),
              onTap: () => clear('storage', const ['storage'], 'Cleared site storage for $label'),
            ),
            ListTile(
              key: const Key('appBrowserClearDataConfirm'),
              leading: Icon(LucideIcons.trash2, size: 20, color: Theme.of(context).colorScheme.error),
              title: Text(
                context.l10n.appBrowserClearEverything,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              subtitle: Text(context.l10n.appBrowserClearEverythingHelp(label)),
              onTap: () => clear(
                'all',
                const ['cache', 'cookies', 'storage'],
                'Cleared all data for $label',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
