import 'dart:async' show unawaited;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/age_range.dart' show isTeenModeProvider;
import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/link_browser.dart' show DesktopLinkOutcome;
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import '../../ui/page.dart';
import '../../ui/shell_layout.dart';
import '../home/home_shell.dart' show computerPanelProvider;
import '../library/made_here.dart' show SidePanelTab, sidePanelTabProvider;
import 'app_browser_ask.dart';
import 'app_browser_background.dart';
import 'app_browser_channel.dart';
import 'app_browser_controller.dart';
import 'app_browser_flag.dart';
import 'app_browser_linux.dart';
import 'app_browser_menu.dart';
import 'app_browser_prefs.dart';
import 'app_browser_screen.dart';
import 'app_browser_service.dart';

/// Why the in-app browser isn't available, in plain words (`GET /v1/app-browser`'s `reason`).
String appBrowserReasonText(
  AppLocalizations l10n,
  String? reason, {
  String? linuxInstallCmd,
}) => switch (reason) {
  'not_a_tester' => l10n.appBrowserReasonNotTester,
  'system_off' => l10n.appBrowserReasonSystemOff,
  'workspace_off' => l10n.appBrowserReasonWorkspaceOff,
  'unavailable' => l10n.appBrowserReasonUnavailable,
  'needs_macos_14' => l10n.appBrowserReasonNeedsMacos14,
  'needs_webview2' => l10n.appBrowserReasonNeedsWebview2,
  'needs_webkitgtk' => l10n.appBrowserReasonNeedsWebkitgtk(
    linuxInstallCmd ?? currentLinuxWebKitInstallCommand(),
  ),
  'unsupported' => l10n.appBrowserReasonUnsupported,
  _ => l10n.appBrowserReasonOff,
};

String _titleForDevice(AppLocalizations l10n) => appBrowserTitleFor(l10n);

/// Microsoft's page for the WebView2 runtime that the Windows browser needs
/// (docs/WINDOWS-BROWSER-PLAN.md §2).
const webView2DownloadUrl = 'https://developer.microsoft.com/microsoft-edge/webview2/';

const _kinds = ['banking', 'health', 'passwords', 'government'];

final _supportProvider = FutureProvider.autoDispose<AppBrowserSupport>(
  (ref) => ref.read(appBrowserProvider.notifier).support(),
);
final _hasTokenProvider = FutureProvider.autoDispose.family<bool, String>(
  (ref, id) async =>
      await ref.read(appBrowserTokenStoreProvider).read(id) != null,
);

/// The row in Settings → Device connections (plan §1.3, §4): only in a build with the in-app
/// browser, on a phone or Mac, and when the server offers it or this device already has a row.
class AppBrowserDeviceTile extends ConsumerWidget {
  const AppBrowserDeviceTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!kAppBrowserCode || !ref.watch(appBrowserOnProvider)) {
      return const SizedBox.shrink();
    }
    final st = ref.watch(appBrowserStatusProvider).value;
    if (st == null || (!st.available && st.device == null)) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final d = st.device;
    final support = ref.watch(_supportProvider).value;
    final needsWebkit = support != null &&
        !support.supported &&
        (support.reason == 'needs_webkitgtk' || support.reason == 'needs_webview2');
    final subtitle = needsWebkit
        ? appBrowserReasonText(l10n, support.reason)
        : !st.available
        ? l10n.appBrowserSwitchedOff(appBrowserReasonText(l10n, st.reason))
        : d != null && d.enabled
        ? l10n.appBrowserOn
        : l10n.appBrowserOff;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.md),
      child: GroupedCard(
        children: [
          GroupedTile(
            key: const Key('appBrowserDeviceTile'),
            icon: LucideIcons.globe,
            title: _titleForDevice(l10n),
            subtitle: subtitle,
            onTap: () => context.push('/settings/phone-browser'),
          ),
        ],
      ),
    );
  }
}

/// Whether the person can open the browser by hand here: built in, on this kind of device, and
/// switched on and paired for this phone or computer.
final appBrowserReadyProvider = Provider<bool>((ref) {
  if (!kAppBrowserCode || !ref.watch(appBrowserOnProvider)) return false;
  final st = ref.watch(appBrowserStatusProvider).value;
  final d = st?.device;
  return st != null && st.available && d != null && d.enabled;
});

/// Opens the in-app browser from a chat: on Desktop chats it opens the Right Stage to the
/// `Browser` tab so Chat stays visible in the middle column; everywhere else (phones, tablets,
/// narrow windows, Settings) it opens full-window Focus Mode on the root navigator.
Future<void> openAppBrowserByHand(
  BuildContext context,
  WidgetRef ref, {
  String? botId,
  String trigger = 'globe_button',
}) {
  final shell = ShellLayout.maybeOf(context);
  final resolvedBotId =
      botId ??
      (shell != null
          ? RegExp(r'^/bots/([^/]+)/chat').firstMatch(shell.location)?.group(1)
          : null);
  if (shell?.size == LayoutSize.desktop &&
      resolvedBotId != null &&
      !ref.read(isTeenModeProvider)) {
    ref.read(computerPanelProvider.notifier).open();
    ref
        .read(sidePanelTabProvider.notifier)
        .set(resolvedBotId, SidePanelTab.browser);
    Analytics.log('side_panel_stage_changed', {
      'tab': 'browser',
      'trigger': trigger,
    });
    return Future<void>.value();
  }
  return openAppBrowser(
    context,
    person: !ref.read(appBrowserProvider).botActive,
    botId: resolvedBotId,
  );
}

/// Opens a clicked web link in the desktop in-app browser:
/// - If a bot is actively using the browser, returns [DesktopLinkOutcome.botActive] so the caller
///   falls back to the external browser without interrupting the bot.
/// - On a wide desktop window while inside a bot chat (and not in Teen Mode), auto-unhides the
///   right-hand side pane and switches to the `Browser` tab.
/// - On narrow windows (or outside a bot chat, such as Settings/Library/Help), opens full-window
///   Focus Mode on the root navigator.
Future<DesktopLinkOutcome> openDesktopWebLinkInApp(
  BuildContext? context,
  WidgetRef ref,
  Uri uri, {
  required String location,
  String trigger = 'click',
}) async {
  if (context == null ||
      !context.mounted ||
      !kAppBrowserCode ||
      !ref.read(appBrowserOnProvider)) {
    return DesktopLinkOutcome.unavailable;
  }
  if (ref.read(appBrowserProvider).botActive) {
    return DesktopLinkOutcome.botActive;
  }
  final ok = await ref
      .read(appBrowserProvider.notifier)
      .openForPerson(uri.toString());
  if (!ok) return DesktopLinkOutcome.siteRefused;
  if (!context.mounted) return DesktopLinkOutcome.unavailable;

  final layout = layoutFor(MediaQuery.sizeOf(context).width);
  final botId = RegExp(r'^/bots/([^/]+)/chat').firstMatch(location)?.group(1);
  if (layout == LayoutSize.desktop &&
      botId != null &&
      !ref.read(isTeenModeProvider)) {
    ref.read(computerPanelProvider.notifier).open();
    ref.read(sidePanelTabProvider.notifier).set(botId, SidePanelTab.browser);
    Analytics.log('side_panel_stage_changed', {
      'tab': 'browser',
      'trigger': 'link_click',
    });
    return DesktopLinkOutcome.sidePane;
  }

  unawaited(openAppBrowser(context, person: true, botId: botId));
  return DesktopLinkOutcome.focusMode;
}

/// Opens the full-window browser on the root navigator so it never covers Chat inside the middle
/// column of a 3-column desktop shell (UNIFIED-LIVE-BROWSER-PLAN §3.3).
Future<void> openAppBrowser(
  BuildContext context, {
  bool person = false,
  String? botId,
  bool fromPanel = false,
}) => Navigator.of(context, rootNavigator: true).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => AppBrowserScreen(
      person: person,
      botId: botId,
      fromPanel: fromPanel,
    ),
  ),
);

/// Settings → Device connections → Browser on This Phone / Mac (plan §1.3, §1.4, §3, §4).
class AppBrowserSettingsScreen extends ConsumerStatefulWidget {
  const AppBrowserSettingsScreen({super.key});

  @override
  ConsumerState<AppBrowserSettingsScreen> createState() =>
      _AppBrowserSettingsScreenState();
}

class _AppBrowserSettingsScreenState
    extends ConsumerState<AppBrowserSettingsScreen> {
  var _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    await runGuarded(context, action);
    if (!mounted) return;
    ref.invalidate(appBrowserStatusProvider);
    setState(() => _busy = false);
  }

  Future<void> _turn(
    AppBrowserState st,
    bool on, {
    required bool hasToken,
  }) async {
    Haptic.toggle(on);
    final l10n = context.l10n;
    final service = ref.read(appBrowserServiceProvider);
    final d = st.device;
    if (!on) {
      if (d != null) {
        await _run(
          () =>
              ref.read(backendProvider).updateAppBrowser(d.id, enabled: false),
        );
      }
      return;
    }
    final name = switch (appBrowserSystem) {
      'ios' => l10n.appBrowserDeviceIos,
      'macos' => l10n.appBrowserDeviceMac,
      'linux' => l10n.appBrowserDeviceLinux,
      'windows' => l10n.appBrowserDeviceWindows,
      _ => l10n.appBrowserDeviceAndroid,
    };
    await _run(() async {
      if (d == null) {
        await service.pair(name: name);
      } else if (!hasToken) {
        // Paired on an earlier install: this one has no token, so pair again.
        await service.unpair(d.id, manual: false);
        await service.pair(name: name);
      } else {
        await ref.read(backendProvider).updateAppBrowser(d.id, enabled: true);
      }
    });
  }

  Future<void> _update(
    LocalDevice d, {
    List<String>? bots,
    bool? allBots,
    String? browserMode,
    List<String>? allowed,
    List<String>? blocked,
    List<String>? neverAsk,
    List<String>? kinds,
  }) => _run(
    () => ref
        .read(backendProvider)
        .updateAppBrowser(
          d.id,
          botIds: bots,
          allBots: allBots,
          browserMode: browserMode,
          allowedSites: allowed,
          blockedSites: blocked,
          neverAskSites: neverAsk,
          allowedKinds: kinds,
        ),
  );

  Future<void> _unpair(LocalDevice d) async {
    final l10n = context.l10n;
    final ok = await showConfirm(
      context: context,
      title: l10n.appBrowserUnpair,
      message: l10n.appBrowserUnpairConfirm,
      confirmLabel: l10n.appBrowserUnpair,
      confirmKey: const Key('appBrowserUnpairConfirm'),
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _run(() => ref.read(appBrowserServiceProvider).unpair(d.id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final system = appBrowserSystem;
    final isMac = system == 'macos';
    final isLinux = system == 'linux';
    final isWindows = system == 'windows';
    final title = _titleForDevice(l10n);
    if (!kAppBrowserCode || !ref.watch(appBrowserOnProvider)) {
      return SubPage(title: title, children: const []);
    }
    return SubPage(
      title: title,
      body: AsyncView<AppBrowserState?>(
        value: ref.watch(appBrowserStatusProvider),
        onRetry: () => ref.invalidate(appBrowserStatusProvider),
        data: (st) {
          if (st == null) return const SizedBox.shrink();
          final d = st.device;
          final support = ref.watch(_supportProvider).value;
          final hasToken = d == null
              ? false
              : ref.watch(_hasTokenProvider(d.id)).value ?? true;
          final unsupported = support != null && !support.supported;
          final on =
              d != null &&
              d.enabled &&
              st.available &&
              hasToken &&
              !unsupported;
          final canSwitch = !_busy && (on || (st.available && !unsupported));
          final subtitle = unsupported
              ? (support.reason == 'needs_webkitgtk' ||
                        support.reason == 'needs_webview2')
                    ? appBrowserReasonText(l10n, support.reason)
                    : l10n.appBrowserSwitchedOff(
                        appBrowserReasonText(
                          l10n,
                          support.reason ?? 'unsupported',
                        ),
                      )
              : !st.available
              ? l10n.appBrowserSwitchedOff(
                  appBrowserReasonText(l10n, st.reason),
                )
              : d != null && !hasToken
              ? l10n.appBrowserReasonNoToken
              : isMac
              ? l10n.appBrowserSwitchHelpMac
              : isLinux
              ? l10n.appBrowserSwitchHelpLinux
              : isWindows
              ? l10n.appBrowserSwitchHelpWindows
              : l10n.appBrowserSwitchHelp;
          return PageColumn(
            children: [
              FormNote(
                isMac
                    ? l10n.appBrowserHelpMac
                    : isLinux
                    ? l10n.appBrowserHelpLinux
                    : isWindows
                    ? l10n.appBrowserHelpWindows
                    : l10n.appBrowserHelp,
                icon: LucideIcons.shieldCheck,
              ),
              const SizedBox(height: AppSpace.md),
              GroupedCard(
                children: [
                  GroupedTile(
                    icon: LucideIcons.globe,
                    title: title,
                    subtitle: subtitle,
                    onTap: canSwitch
                        ? () => _turn(st, !on, hasToken: hasToken)
                        : null,
                    trailing: Switch(
                      key: const Key('appBrowserSwitch'),
                      value: on,
                      onChanged: canSwitch
                          ? (v) => _turn(st, v, hasToken: hasToken)
                          : null,
                    ),
                  ),
                  if (system == 'android' && on && kAppBrowserBg)
                    GroupedTile(
                      icon: LucideIcons.play,
                      title: context.l10n.appBrowserKeepGoing,
                      subtitle: context.l10n.appBrowserKeepGoingHelp,
                      onTap: () {
                        final next = !ref.read(appBrowserKeepGoingProvider);
                        Haptic.toggle(next);
                        ref.read(appBrowserKeepGoingProvider.notifier).set(next);
                      },
                      trailing: Switch(
                        key: const Key('appBrowserKeepGoingSwitch'),
                        value: ref.watch(appBrowserKeepGoingProvider),
                        onChanged: (v) {
                          Haptic.toggle(v);
                          ref.read(appBrowserKeepGoingProvider.notifier).set(v);
                        },
                      ),
                    ),
                ],
              ),
              // Windows without the WebView2 runtime (or an old one): Microsoft's download page.
              if (unsupported && support.reason == 'needs_webview2')
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    key: const Key('appBrowserGetWebview2'),
                    icon: const Icon(LucideIcons.externalLink, size: 16),
                    label: Text(l10n.appBrowserGetWebview2),
                    onPressed: () => launchUrl(
                      Uri.parse(webView2DownloadUrl),
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                ),
              if (d != null) ..._deviceSections(context, d, on),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _deviceSections(BuildContext context, LocalDevice d, bool on) {
    final l10n = context.l10n;
    final bots = ref.watch(botsProvider).value ?? const <Bot>[];
    final allBots = d.allBots ?? true;
    final rawMode = d.browserMode?.value ?? 'auto';
    // Legacy "device" behaves identically to Smart ("auto") on the server (§1 #3).
    final mode = rawMode == 'device' ? 'auto' : rawMode;
    final allowed = d.allowedSites ?? const <String>[];
    final blocked = d.blockedSites ?? const <String>[];
    final neverAsk = d.neverAskSites ?? const <String>[];
    final kinds = [
      for (final k in d.allowedKinds ?? const <SiteKind>[]) k.value,
    ];
    Widget siteRow(String site, String kind) {
      final (icon, color, label) = switch (kind) {
        'always' => (
          LucideIcons.circleCheck,
          context.appColors.positive,
          l10n.appBrowserAlways,
        ),
        'never_ask' => (
          LucideIcons.monitor,
          context.colorScheme.onSurfaceVariant,
          l10n.appBrowserNeverAsk,
        ),
        _ => (
          LucideIcons.ban,
          context.appColors.negative,
          l10n.appBrowserNever,
        ),
      };
      return GroupedTile(
        key: Key('appBrowserSite-$site'),
        icon: icon,
        iconColor: color,
        title: site,
        subtitle: label,
        trailing: IconButton(
          key: Key('appBrowserRemoveSite-$site'),
          tooltip: l10n.appBrowserRemoveSite(site),
          icon: const Icon(LucideIcons.x, size: 18),
          onPressed: _busy
              ? null
              : () => switch (kind) {
                  'always' => _update(d, allowed: [...allowed]..remove(site)),
                  'never_ask' => _update(
                    d,
                    neverAsk: [...neverAsk]..remove(site),
                  ),
                  _ => _update(d, blocked: [...blocked]..remove(site)),
                },
        ),
      );
    }

    return [
      const SizedBox(height: AppSpace.md),
      SectionHeader(title: l10n.appBrowserModeHeader),
      GroupedCard(
        children: [
          for (final (value, title, subtitle) in [
            // Smart default (SMART-BROWSER-ROUTING-PLAN §1 #3).
            (
              'auto',
              l10n.appBrowserModeAuto,
              l10n.appBrowserModeAutoHelp,
            ),
            // Every page here while the chat is open (APP-BROWSER-ALWAYS-PLAN §3 B).
            (
              'always',
              l10n.appBrowserModeAlways,
              l10n.appBrowserModeAlwaysHelp,
            ),
            ('ask', l10n.appBrowserModeAsk, l10n.appBrowserModeAskHelp),
            (
              'computer',
              l10n.appBrowserModeComputer,
              l10n.appBrowserModeComputerHelp,
            ),
          ])
            GroupedTile(
              key: Key('appBrowserMode-$value'),
              icon: value == 'auto'
                  ? LucideIcons.sparkles
                  : value == 'always'
                  ? LucideIcons.globe
                  : value == 'ask'
                  ? LucideIcons.circleHelp
                  : LucideIcons.monitor,
              title: title,
              subtitle: subtitle,
              onTap: _busy || mode == value
                  ? null
                  : () {
                      Haptic.select();
                      _update(d, browserMode: value);
                    },
              trailing: Icon(
                mode == value ? LucideIcons.circleCheck : LucideIcons.circle,
                size: 20,
                color: mode == value
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.4,
                      ),
              ),
            ),
        ],
      ),
      const SizedBox(height: AppSpace.md),
      SectionHeader(title: l10n.appBrowserBots),
      GroupedCard(
        children: [
          GroupedTile(
            key: const Key('appBrowserAllBotsRow'),
            icon: LucideIcons.users,
            title: l10n.appBrowserAllBots,
            subtitle: l10n.appBrowserAllBotsHelp,
            onTap: _busy
                ? null
                : () {
                    Haptic.toggle(!allBots);
                    _update(d, allBots: !allBots);
                  },
            trailing: Switch(
              key: const Key('appBrowserAllBots'),
              value: allBots,
              onChanged: _busy
                  ? null
                  : hapticOnChanged((v) => _update(d, allBots: v)),
            ),
          ),
          if (!allBots) ...[
            if (bots.isEmpty)
              Padding(
                padding: const EdgeInsets.all(AppSpace.md),
                child: Text(l10n.appBrowserNoBots),
              )
            else
              for (final b in bots)
                GroupedTile(
                  key: Key('appBrowserBotRow-${b.id}'),
                  icon: LucideIcons.bot,
                  title: b.name,
                  // The whole row switches it, not only the small switch.
                  onTap: _busy
                      ? null
                      : () => _update(
                          d,
                          bots: d.allowedBotIds.contains(b.id)
                              ? [...d.allowedBotIds.where((id) => id != b.id)]
                              : [...d.allowedBotIds, b.id],
                        ),
                  trailing: Switch(
                    key: Key('appBrowserBot-${b.id}'),
                    value: d.allowedBotIds.contains(b.id),
                    onChanged: _busy
                        ? null
                        : hapticOnChanged(
                            (v) => _update(
                              d,
                              bots: v
                                  ? [...d.allowedBotIds, b.id]
                                  : [
                                      ...d.allowedBotIds.where(
                                        (id) => id != b.id,
                                      ),
                                    ],
                            ),
                          ),
                  ),
                ),
          ],
        ],
      ),
      if (!allBots)
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.xxs,
            AppSpace.xs,
            AppSpace.xxs,
            0,
          ),
          child: FormNote(l10n.appBrowserBotsHelp),
        ),
      const SizedBox(height: AppSpace.md),
      SectionHeader(title: l10n.appBrowserSites),
      if (allowed.isEmpty && blocked.isEmpty && neverAsk.isEmpty)
        FormNote(l10n.appBrowserNoSites)
      else ...[
        GroupedCard(
          children: [
            for (final s in allowed) siteRow(s, 'always'),
            for (final s in neverAsk) siteRow(s, 'never_ask'),
            for (final s in blocked) siteRow(s, 'never'),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.xxs,
            AppSpace.xs,
            AppSpace.xxs,
            0,
          ),
          child: FormNote(l10n.appBrowserSitesHelp),
        ),
      ],
      const SizedBox(height: AppSpace.md),
      SectionHeader(title: l10n.appBrowserKinds),
      GroupedCard(
        children: [
          for (final k in _kinds)
            GroupedTile(
              icon: switch (k) {
                'banking' => LucideIcons.landmark,
                'health' => LucideIcons.heartPulse,
                'passwords' => LucideIcons.keyRound,
                _ => LucideIcons.idCard,
              },
              title: appBrowserKindLabel(l10n, k),
              onTap: _busy
                  ? null
                  : () => _update(
                      d,
                      kinds: kinds.contains(k)
                          ? [...kinds.where((x) => x != k)]
                          : [...kinds, k],
                    ),
              trailing: Switch(
                key: Key('appBrowserKind-$k'),
                value: kinds.contains(k),
                onChanged: _busy
                    ? null
                    : hapticOnChanged(
                        (v) => _update(
                          d,
                          kinds: v
                              ? [...kinds, k]
                              : [...kinds.where((x) => x != k)],
                        ),
                      ),
              ),
            ),
        ],
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.xxs,
          AppSpace.xs,
          AppSpace.xxs,
          0,
        ),
        child: FormNote(l10n.appBrowserKindsHelp),
      ),
      const SizedBox(height: AppSpace.md),
      GroupedCard(
        children: [
          GroupedTile(
            key: const Key('appBrowserSignIn'),
            icon: LucideIcons.logInDir,
            title: l10n.appBrowserSignIn,
            subtitle: l10n.appBrowserSignInHelp,
            onTap: on ? () => openAppBrowser(context, person: true) : null,
          ),
          GroupedTile(
            key: const Key('appBrowserClearData'),
            icon: LucideIcons.eraser,
            title: l10n.appBrowserClearData,
            subtitle: l10n.appBrowserClearDataHelp,
            onTap: () => showGranularClearDataSheet(context, ref, source: 'settings'),
          ),
          GroupedTile(
            key: const Key('appBrowserUnpair'),
            icon: LucideIcons.unlink,
            title: l10n.appBrowserUnpair,
            destructive: true,
            onTap: _busy ? null : () => _unpair(d),
          ),
        ],
      ),
      const SizedBox(height: AppSpace.md),
      ..._browserPreferencesSections(context),
    ];
  }

  List<Widget> _browserPreferencesSections(BuildContext context) {
    final prefs = ref.watch(appBrowserPrefsProvider);
    final notifier = ref.read(appBrowserPrefsProvider.notifier);
    final browser = ref.read(appBrowserProvider.notifier);

    Future<void> apply(
      String setting,
      Future<void> Function() change, {
      String scope = 'global',
    }) async {
      await change();
      await browser.applyConfig();
      Analytics.log('app_browser_setting_changed', {
        'setting': setting,
        'scope': scope,
        'source': 'settings',
        'system': ?appBrowserSystem,
      });
    }

    String uaLabel(AppBrowserUaPreset p) => switch (p) {
      AppBrowserUaPreset.automatic => 'Automatic (recommended)',
      AppBrowserUaPreset.desktopSafari => 'Desktop Safari (macOS)',
      AppBrowserUaPreset.desktopChrome => 'Desktop Chrome',
      AppBrowserUaPreset.mobileSafari => 'Mobile Safari (iOS)',
      AppBrowserUaPreset.mobileChrome => 'Mobile Chrome (Android)',
      AppBrowserUaPreset.custom =>
        prefs.customUserAgent.isEmpty ? 'Custom' : 'Custom (${prefs.customUserAgent})',
    };

    Future<void> pickUserAgent() async {
      final picked = await showChoiceSheet<AppBrowserUaPreset>(
        context,
        title: context.l10n.appBrowserUserAgent,
        choices: [
          for (final p in AppBrowserUaPreset.values)
            Choice(value: p, label: uaLabel(p)),
        ],
        selected: prefs.userAgentPreset,
      );
      if (picked == null || !context.mounted) return;
      if (picked.value == AppBrowserUaPreset.custom) {
        final ctrl = TextEditingController(text: prefs.customUserAgent);
        final custom = await showDialog<String>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(context.l10n.appBrowserCustomUserAgent),
            content: TextField(
              controller: ctrl,
              // A user-agent string is code: it reads left to right in every language.
              textDirection: TextDirection.ltr,
              autofocus: true,
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(hintText: 'Mozilla/5.0 …'), // l10n-ok: sample user-agent text
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(context.l10n.cancel)),
              FilledButton(onPressed: () => Navigator.pop(ctx, ctrl.text), child: Text(context.l10n.save)),
            ],
          ),
        );
        ctrl.dispose();
        if (custom == null || !mounted) return;
        await apply(
          'user_agent',
          () => notifier.update(
            (p) => p.copyWith(
              userAgentPreset: AppBrowserUaPreset.custom,
              customUserAgent: custom.trim(),
            ),
          ),
        );
      } else {
        await apply(
          'user_agent',
          () => notifier.update((p) => p.copyWith(userAgentPreset: picked.value)),
        );
      }
    }

    Future<void> pickZoom() async {
      final picked = await showChoiceSheet<int>(
        context,
        title: context.l10n.appBrowserDefaultZoom,
        choices: [for (final z in kAppBrowserZoomLevels) Choice(value: z, label: '$z%')],
        selected: prefs.pageZoom,
      );
      if (picked == null || !mounted) return;
      await apply('zoom', () => notifier.update((p) => p.copyWith(pageZoom: picked.value)));
    }

    Future<void> pickAppearance() async {
      final picked = await showChoiceSheet<AppBrowserAppearance>(
        context,
        title: context.l10n.appBrowserPageAppearance,
        choices: [
          Choice(value: AppBrowserAppearance.followApp, label: context.l10n.appBrowserFollowCasama),
          Choice(value: AppBrowserAppearance.light, label: context.l10n.themeLight),
          Choice(value: AppBrowserAppearance.dark, label: context.l10n.themeDark),
        ],
        selected: prefs.appearance,
      );
      if (picked == null || !mounted) return;
      await apply('appearance', () => notifier.update((p) => p.copyWith(appearance: picked.value)));
    }

    Future<void> pickAutoplay() async {
      final picked = await showChoiceSheet<AppBrowserAutoplayPolicy>(
        context,
        title: context.l10n.appBrowserMediaAutoplay,
        choices: [
          Choice(value: AppBrowserAutoplayPolicy.requireTap, label: context.l10n.appBrowserAutoplayRequireTap),
          Choice(value: AppBrowserAutoplayPolicy.allowMuted, label: context.l10n.appBrowserAutoplayAllowMuted),
          Choice(value: AppBrowserAutoplayPolicy.allow, label: context.l10n.allow),
        ],
        selected: prefs.autoplayPolicy,
      );
      if (picked == null || !mounted) return;
      await apply('autoplay', () => notifier.update((p) => p.copyWith(autoplayPolicy: picked.value)));
    }

    return [
      SectionHeader(title: context.l10n.appBrowserDisplayIdentity),
      GroupedCard(
        children: [
          if (appBrowserIsDesktopApp)
            GroupedTile(
              key: const Key('appBrowserPrefMobile'),
              icon: LucideIcons.smartphone,
              title: context.l10n.appBrowserRequestMobileSite,
              subtitle: context.l10n.appBrowserDefaultSitesHelp,
              onTap: () {
                final next = !prefs.mobileMode;
                Haptic.toggle(next);
                apply('mobile_mode', () => notifier.update((p) => p.copyWith(mobileMode: next)));
              },
              trailing: Switch(
                value: prefs.mobileMode,
                onChanged: hapticOnChanged(
                  (v) => apply('mobile_mode', () => notifier.update((p) => p.copyWith(mobileMode: v))),
                ),
              ),
            )
          else
            GroupedTile(
              key: const Key('appBrowserPrefDesktop'),
              icon: LucideIcons.monitor,
              title: context.l10n.appBrowserRequestDesktopSite,
              subtitle: context.l10n.appBrowserDefaultSitesHelp,
              onTap: () {
                final next = !prefs.desktopMode;
                Haptic.toggle(next);
                apply('desktop_mode', () => notifier.update((p) => p.copyWith(desktopMode: next)));
              },
              trailing: Switch(
                value: prefs.desktopMode,
                onChanged: hapticOnChanged(
                  (v) => apply('desktop_mode', () => notifier.update((p) => p.copyWith(desktopMode: v))),
                ),
              ),
            ),
          GroupedTile(
            key: const Key('appBrowserPrefZoom'),
            icon: LucideIcons.zoomIn,
            title: context.l10n.appBrowserDefaultZoom,
            subtitle: '${prefs.pageZoom}%',
            onTap: pickZoom,
          ),
          GroupedTile(
            key: const Key('appBrowserPrefUa'),
            icon: LucideIcons.fingerprint,
            title: context.l10n.appBrowserUserAgent,
            subtitle: uaLabel(prefs.userAgentPreset),
            onTap: pickUserAgent,
          ),
          GroupedTile(
            key: const Key('appBrowserPrefAppearance'),
            icon: LucideIcons.contrast,
            title: context.l10n.appBrowserPageAppearance,
            subtitle: switch (prefs.appearance) {
              AppBrowserAppearance.followApp => context.l10n.appBrowserFollowCasama,
              AppBrowserAppearance.light => context.l10n.themeLight,
              AppBrowserAppearance.dark => context.l10n.themeDark,
            },
            onTap: pickAppearance,
          ),
        ],
      ),
      const SizedBox(height: AppSpace.md),
      SectionHeader(title: context.l10n.appBrowserPrivacyContent),
      GroupedCard(
        children: [
          GroupedTile(
            key: const Key('appBrowserPrefBlockExternal'),
            icon: LucideIcons.shieldAlert,
            title: context.l10n.appBrowserBlockExternal,
            subtitle: context.l10n.appBrowserBlockExternalHelp,
            onTap: () {
              final next = !prefs.blockExternalApps;
              Haptic.toggle(next);
              apply(
                'block_external_apps',
                () => notifier.update((p) => p.copyWith(blockExternalApps: next)),
              );
            },
            trailing: Switch(
              value: prefs.blockExternalApps,
              onChanged: hapticOnChanged(
                (v) => apply(
                  'block_external_apps',
                  () => notifier.update((p) => p.copyWith(blockExternalApps: v)),
                ),
              ),
            ),
          ),
          GroupedTile(
            key: const Key('appBrowserPrefPopups'),
            icon: LucideIcons.appWindow,
            title: context.l10n.appBrowserBlockPopups,
            subtitle: prefs.popupPolicy == AppBrowserPopupPolicy.block
                ? context.l10n.appBrowserPopupsBlocked
                : context.l10n.appBrowserPopupsSameTab,
            onTap: () {
              final next = prefs.popupPolicy != AppBrowserPopupPolicy.block;
              Haptic.toggle(next);
              apply(
                'popups',
                () => notifier.update(
                  (p) => p.copyWith(
                    popupPolicy: next ? AppBrowserPopupPolicy.block : AppBrowserPopupPolicy.sameTab,
                  ),
                ),
              );
            },
            trailing: Switch(
              value: prefs.popupPolicy == AppBrowserPopupPolicy.block,
              onChanged: hapticOnChanged(
                (v) => apply(
                  'popups',
                  () => notifier.update(
                    (p) => p.copyWith(
                      popupPolicy: v ? AppBrowserPopupPolicy.block : AppBrowserPopupPolicy.sameTab,
                    ),
                  ),
                ),
              ),
            ),
          ),
          GroupedTile(
            key: const Key('appBrowserPrefAutoplay'),
            icon: LucideIcons.playCircle,
            title: context.l10n.appBrowserMediaAutoplay,
            subtitle: switch (prefs.autoplayPolicy) {
              AppBrowserAutoplayPolicy.requireTap => context.l10n.appBrowserAutoplayRequireTap,
              AppBrowserAutoplayPolicy.allowMuted => context.l10n.appBrowserAutoplayAllowMuted,
              AppBrowserAutoplayPolicy.allow => context.l10n.allow,
            },
            onTap: pickAutoplay,
          ),
          GroupedTile(
            key: const Key('appBrowserPrefJs'),
            icon: LucideIcons.code,
            title: context.l10n.appBrowserJavaScript,
            subtitle: context.l10n.appBrowserJavaScriptHelp,
            onTap: () {
              final next = !prefs.javascriptEnabled;
              Haptic.toggle(next);
              apply(
                'javascript',
                () => notifier.update((p) => p.copyWith(javascriptEnabled: next)),
              );
            },
            trailing: Switch(
              value: prefs.javascriptEnabled,
              onChanged: hapticOnChanged(
                (v) => apply(
                  'javascript',
                  () => notifier.update((p) => p.copyWith(javascriptEnabled: v)),
                ),
              ),
            ),
          ),
          GroupedTile(
            key: const Key('appBrowserPrefThirdPartyCookies'),
            icon: LucideIcons.cookie,
            title: context.l10n.appBrowserBlockThirdPartyCookies,
            subtitle: context.l10n.appBrowserBlockThirdPartyCookiesHelp,
            onTap: () {
              final next = !prefs.blockThirdPartyCookies;
              Haptic.toggle(next);
              apply(
                'third_party_cookies',
                () => notifier.update((p) => p.copyWith(blockThirdPartyCookies: next)),
              );
            },
            trailing: Switch(
              value: prefs.blockThirdPartyCookies,
              onChanged: hapticOnChanged(
                (v) => apply(
                  'third_party_cookies',
                  () => notifier.update((p) => p.copyWith(blockThirdPartyCookies: v)),
                ),
              ),
            ),
          ),
        ],
      ),
      if (prefs.sites.isNotEmpty) ...[
        const SizedBox(height: AppSpace.md),
        SectionHeader(title: context.l10n.appBrowserSiteOverrides),
        GroupedCard(
          children: [
            for (final entry in prefs.sites.entries)
              GroupedTile(
                icon: LucideIcons.globe,
                title: entry.key,
                subtitle: [
                  if (entry.value.desktopMode != null)
                    entry.value.desktopMode! ? 'Desktop Site' : 'Mobile Site',
                  if (entry.value.pageZoom != null) 'Zoom ${entry.value.pageZoom}%',
                  if (entry.value.userAgentPreset != null) entry.value.userAgentPreset!.name,
                ].join(' · '),
                trailing: IconButton(
                  tooltip: context.l10n.appBrowserResetOverride,
                  icon: const Icon(LucideIcons.x, size: 18),
                  onPressed: () => apply(
                    'desktop_mode',
                    () => notifier.removeSite(entry.key),
                    scope: 'site',
                  ),
                ),
              ),
          ],
        ),
      ],
    ];
  }
}
