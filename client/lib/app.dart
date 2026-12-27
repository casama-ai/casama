import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart' show BotStatusEnum;
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

import 'core/age_range.dart';
import 'core/background_tickers.dart';
import 'core/app_language.dart';
import 'core/file_provider.dart';
import 'core/fold/fold.dart';
import 'core/local_cache.dart';
import 'core/ads_attribution.dart';
import 'core/media_cache.dart';
import 'core/install_tracker.dart';
import 'core/providers.dart';
import 'core/supabase_backend.dart';
import 'features/welcome/guest_preview_sheet.dart' show GuestPreviewState;
import 'core/shortcuts.dart';
import 'core/widgets.dart';
import 'core/analytics.dart';
import 'core/attribution.dart';
import 'core/billing.dart';
import 'features/referrals/partners.dart' show partnerAutoClaimProvider;
import 'features/voice/call_glance.dart';
import 'features/billing/billing_screen.dart';
import 'features/billing/app_open_paywall.dart';
import 'features/billing/out_of_credits.dart';
import 'features/billing/paywall.dart' show PaywallState;

import 'core/mobile_extras.dart';
import 'core/link_browser.dart';
import 'core/mac_bridge.dart';
import 'features/app_browser/app_browser_settings.dart'
    show openDesktopWebLinkInApp;
import 'core/open_links.dart';
import 'core/push.dart';
import 'core/review_prompt.dart';
import 'core/app_update/app_update.dart';
import 'core/updater.dart';
import 'features/notifications/notifications_primer.dart';
import 'features/settings/name_step.dart';
import 'features/privacy/ai_consent_step.dart';
import 'features/welcome/first_value_gate.dart';
import 'features/welcome/goal_picker_step.dart';
import 'features/welcome/heard_from_step.dart';
import 'features/welcome/post_value_trial_sheet.dart';
import 'features/welcome/value_intro_step.dart';
import 'features/companion/companion_controller.dart';
import 'features/companion/companion_overlay.dart';
import 'features/companion/desktop_shell.dart';
import 'core/router.dart';
import 'core/admin_security.dart';
import 'features/admin/admin_security_gate.dart';
import 'core/remote_config.dart';
import 'core/route_title.dart';
import 'core/theme.dart';
import 'core/tracking_permission.dart';
import 'ui/app_scroll_behavior.dart';
import 'ui/server_reachability_bar.dart';
import 'theme/appearance.dart';
import 'theme/wallpaper.dart';
import 'ui/text_scale.dart';
import 'l10n/generated/app_localizations.dart';
import 'l10n/delegates.dart';
import 'features/devices/device_sync.dart';
import 'features/voice/call_bubble.dart';
import 'features/selfhost/guided_setup.dart';
import 'features/selfhost/server_license.dart';
import 'ui/effects.dart';
import 'ui/outside_shell.dart';
import 'features/island/island_bridge.dart';
import 'features/widgets/glance_sync.dart';
import 'features/widgets/canvas_sync.dart' show canvasSyncProvider;
import 'features/watch/watch_bridge.dart';
import 'features/app_lock/lock_screen.dart';
import 'features/permissions/permissions_reporter.dart';
import 'features/app_browser/app_browser_flag.dart';
import 'features/app_browser/app_browser_service.dart';
import 'features/siri/focus_filter.dart';
import 'features/siri/siri_bridge.dart';
import 'features/app_functions/app_functions.dart';
import 'features/move/moved_screen.dart';

class CasamaApp extends ConsumerWidget {
  const CasamaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 402 from the server (plan limit, out of credits) opens the paywall (Casama Cloud only).
    onPaymentRequired ??= showPaywall;
    onOutOfCredits ??= openOutOfCredits;
    // Services kept running for the app's lifetime. Listened to rather than watched: none of them
    // changes what this widget builds, so a change in one mustn't rebuild the whole app.
    void keep(ProviderListenable<Object?> provider) => ref.listen(provider, (_, _) {});
    keep(pushProvider);
    // Store purchases (Ask to Buy approvals, redelivered ones) are verified from launch, not only
    // once Billing or the paywall opens.
    keep(purchaseVerifierProvider);
    keep(macBridgeProvider);
    // casama:// and casama.ai links on macOS (D-326) and casama:// links on Linux.
    keep(macOpenLinksProvider);
    keep(updaterProvider);
    // Newer builds: the nudge, the required cover and the web's own reload (UPDATE-PROMPTS-PLAN).
    keep(appUpdateProvider);
    // Device connections (D-149): shared device data stays fresh and runs' requests get answers.
    keep(deviceSyncProvider);
    // System permissions (D-376): this device reports them and answers cards tapped elsewhere.
    keep(permissionsReporterProvider);
    // Desktop: the companion resumes if this computer is paired and on; tray and global shortcut.
    keep(companionControllerProvider);
    // The browser inside the phone app (docs/PHONE-BROWSER-PLAN.md): its device socket while it's on.
    if (kAppBrowserCode && ref.read(appBrowserOnProvider)) keep(appBrowserServiceProvider);
    if (isDesktop) keep(desktopShellProvider);
    // The island (D-324): the feed flows to the Mac's notch and menu bar panel.
    keep(islandBridgeProvider);
    // Widgets on iPhone, Android and the Mac (D-405): the glance, carried while the app is open.
    keep(glanceSyncProvider);
    // The Canvas widget (bot widgets): what bots put on the widgets, carried the same way.
    keep(canvasSyncProvider);
    // Apple Watch and Wear OS (D-410): signs a watch in when it asks, follows workspace switches
    // and sign-out.
    keep(watchBridgeProvider);
    // Mobile: share to bot.
    // A live call on the iPhone's lock screen and Dynamic Island (D-327 §9).
    keep(callGlanceSyncProvider);
    keep(shareToBotProvider);
    // Siri, Spotlight and Shortcuts (iOS, macOS) and Android app shortcuts (D-111).
    keep(shortcutsProvider);
    // Siri acting through the app, Spotlight and what is on screen (docs/SIRI-AI-PLAN.md).
    keep(siriBridgeProvider);
    // Focus Filters, Declared Age Range, and read-only File Provider (docs/APPLE-INTEGRATIONS-PLAN.md).
    keep(focusFilterSyncProvider);
    keep(ageBandSyncProvider);
    keep(fileProviderSyncProvider);
    // Gemini on Android through Casama's AppFunctions (docs/ANDROID-APPFUNCTIONS-PLAN.md); null
    // unless the build switch is on.
    keep(appFunctionsBridgeProvider);
    // A creator's code from a link or Google Play, claimed once signed in (D-543).
    keep(partnerAutoClaimProvider);
    // Ads attribution (docs/ADS-ATTRIBUTION-PLAN.md): Meta's SDK behind its gates, the install
    // record after sign-in and RevenueCat's source fields. Casama Cloud only.
    keep(adsAttributionSyncProvider);
    // Signing out (or a session ending) wipes the offline cache on this device (D-112).
    ref.listen(backendProvider, (prev, next) {
      if (!identical(prev, next)) AdminSecurity.lockSession();
    });
    ref.listen(signedInProvider, (prev, next) {
      if (prev?.value == true && next.value == false) {
        AdminSecurity.lockSession();
        ReviewPrompt.resetSession();
        unawaited(cacheClear(ref.read(localCacheProvider)));
        unawaited(MediaCache.clear());
        // Signed out (or the session ended): say so, then start a new anonymous identity.
        unawaited(() async {
          await Analytics.capture('signed_out');
          await Analytics.reset();
        }());
      } else if (next.value == true) {
        // Signed out, then in (not a cold start with a saved session): the sign-in funnel's end (F1).
        if (prev?.value == false) {
          unawaited(
            Analytics.capture(
              'sign_in_completed',
              properties: {'method': Analytics.takeSignInMethod()},
            ),
          );
        }
        final userId = ref.read(backendProvider).userId;
        if (userId != null) {
          // Identify first so app_opened_first attaches to the signed-in user rather than anonymous.
          unawaited(() async {
            await Analytics.identify(userId);
            await Analytics.trackAppOpenedFirst(userId: userId);
          }());
          unawaited(Analytics.syncInternal(userId, ref.read(backendProvider).isInternalAccount));
          unawaited(Analytics.syncOptOut(ref.read(backendProvider).setAnalyticsOptOut));
          unawaited(Attribution.sync(userId, ref.read(backendProvider).setAttribution));
          unawaited(Analytics.syncAppInstance(userId, ref.read(backendProvider).setAnalyticsInstance));
          Analytics.relaySend = ref.read(backendProvider).relayAnalytics;
        }
      }
    });
    final appearance = ref.watch(appearanceProvider);
    final router = ref.watch(routerProvider);
    // Desktop web links opened in-app route into the right-hand Browser pane (wide windows) or
    // Focus Mode (narrow windows / non-chat screens), falling back to external if a bot is active.
    LinkBrowserInApp.desktopOpenHandler = (uri, {required trigger}) =>
        openDesktopWebLinkInApp(
          router.routerDelegate.navigatorKey.currentContext,
          ref,
          uri,
          location: router.routerDelegate.currentConfiguration.uri.path,
          trigger: trigger,
        );
    // Owner actions outside the console (an admin bot approval, a sign-in code) confirm with a
    // fresh sign-in over whatever screen is open; the server asks for it.
    AdminSecurity.confirmAnywhere = () async {
      final context = router.routerDelegate.navigatorKey.currentContext;
      if (context == null || !context.mounted) return false;
      final l10n = context.l10n;
      final path = AdminSecurity.confirmPath;
      final isSignInCode = path == '/v1/auth/signin-codes';
      final isAdminPath = path != null && path.startsWith('/v1/admin/');
      return showAdminConfirmation(
        context,
        title: isAdminPath ? null : l10n.adminConfirmIdentity,
        help: isSignInCode
            ? l10n.adminConfirmSignInCodeHelp
            : (isAdminPath ? null : l10n.adminConfirmOwnerActionHelp),
      );
    };
    return MaterialApp.router(
      onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
      theme: AppTheme.light(appearance),
      darkTheme: AppTheme.dark(appearance),
      themeMode: appearance.mode,
      themeAnimationDuration: const Duration(milliseconds: 250),
      routerConfig: router,
      localizationsDelegates: appLocalizationsDelegates,
      // The device's language unless Settings → Language picked one (core/app_language.dart).
      locale: ref.watch(appLocaleProvider),
      supportedLocales: ref.watch(supportedAppLocalesProvider),
      debugShowCheckedModeBanner: false,
      // Scrollbars on vertical lists on every platform, phones included.
      scrollBehavior: const AppScrollBehavior(),
      // The wallpaper, painted once behind every navigator: pages are see-through over it, so it
      // stays still while they change and never blacks out or reloads between them.
      // What the window is on a folding phone (D-411): its fold and its side strip, for everything.
      // No endless animation while a desktop window is in the background (D-615).
      builder: (context, child) => BackgroundTickers(
        isActive: () => ref.read(botsProvider).value?.any((b) => b.status == BotStatusEnum.working) ?? false,
        child: FoldScope(
        child: Effects(
        fewer: appearance.fewerEffects,
        child: Wallpaper(
        child: RouteTitle(
        router: router,
        child: limitTextScale(
          context,
          // The app lock (D-375) covers everything under it: the lock screen, the setup a
          // workspace requires, and a cover while the app isn't in front.
          AdminSessionLifecycle(
          child: AppLockGate(
          child: _DismissKeyboard(
            // A bar while the server doesn't answer, once the app is open (D-296).
            child: ServerReachabilityBar(
            // A self-hosted server's license (setup page, grace or expired banner) and updates for
            // the server this app installed (docs/SELF-HOSTING-PLAN.md §6.4).
            child: SelfhostLicenseGate(
            navigatorContext: () => router.routerDelegate.navigatorKey.currentContext,
            // A workspace that moved to another server says where it went (SELFHOST-CLOUD-MODELS-PLAN §7.4.1).
            child: MovedWorkspaceGate(
            child: CompanionOverlay(
              // The server owner's remote settings sit over everything (D-241).
              child: RemoteConfigGate(
                // A minimised call floats over every screen (D-327).
                child: CallBubbleOverlay(
                  child: Under13BlockedGate(
                    child: _FirstRunSteps(child: child ?? const SizedBox.shrink()),
                  ),
                ),
              ),
            ),
            ),
            ),
            ),
          ),
          ),
          ),
        ),
      ),
      ),
      ),
      ),
      ),
    );
  }
}

/// The one-time pages over the app after sign-in: "What should bots call you?" first (see
/// [nameStepNeededProvider]), then "How did you hear about us?" on a new account's first run (see
/// [heardFromNeededProvider]), then "Picks for you" on first run (see [galleryPicksNeededProvider]),
/// then "Turn on notifications" (see [PushRegistrar.needsAsk]).
class _FirstRunSteps extends ConsumerWidget {
  const _FirstRunSteps({required this.child});
  final Widget child;

  /// A step covers the whole app. On a folding phone the step itself keeps clear of the side
  /// strip and the fold (D-411), and the app's plain background fills what it leaves.
  static Widget _cover(BuildContext context, Widget step) => Positioned.fill(
    child: ColoredBox(color: Theme.of(context).scaffoldBackgroundColor, child: OutsideShell(child: step)),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final push = ref.watch(pushProvider);
    // Sign-in finishes first: the two-step code and a new password come before these pages.
    final signInDone = ref.watch(signInFinishedProvider);
    // Consent to send chats to AI providers (D-421) comes before everything, the guided setup too.
    final consent = ref.watch(aiConsentNeededProvider);
    final nameNeeded = ref.watch(nameStepNeededProvider);
    final nameKnown = nameNeeded != null;
    final name = nameNeeded ?? false;
    final orgs = ref.watch(organizationsProvider);
    final orgsReady = !orgs.isLoading && (orgs.value ?? const []).isNotEmpty;
    // New-account onboarding before chat (ONBOARDING-UX-PLAN D1): Value Intro -> Goal Picker.
    // Wait until intro/goal prefs resolve before marking preChatClear so PricingHandoff / Paywall
    // never fire prematurely while preferences are still loading.
    final valueIntroKnown = ref.watch(valueIntroKnownProvider);
    final goalPickerKnown = ref.watch(goalPickerKnownProvider);
    final valueIntro = orgsReady && ref.watch(valueIntroNeededProvider);
    final goalPicker =
        orgsReady && valueIntroKnown && !valueIntro && ref.watch(goalPickerNeededProvider);
    // Once pre-chat onboarding is clear, the real PaywallScreen opens directly via
    // FirstRunPaywallLauncher (after the first reply by default, or before chat via flag).
    final postValueOffer =
        valueIntroKnown &&
        goalPickerKnown &&
        !valueIntro &&
        !goalPicker &&
        ref.watch(postValueOfferNeededProvider);
    final paywallShownThisSession = ref.watch(firstRunPaywallShownThisSessionProvider);
    // Secondary covers (HeardFromStep, NotificationsPrimer) stay out of the way before first value,
    // while organizations / WelcomeScreen are still setting up, and never stack over or right
    // behind the first-run paywall (ONBOARDING-UX-PLAN D2/D7/D8/D9).
    final deferSecondary = ref.watch(deferSecondaryOnboardingProvider);
    final suppressSecondary = deferSecondary || postValueOffer || paywallShownThisSession;
    final heardFromNeeded = ref.watch(heardFromNeededProvider);
    final notifyTrigger = ref.watch(notificationsPrimerTriggerProvider);
    // The guided setup (D-309) asks for the name itself and is a page of its own: these wait.
    return ListenableBuilder(
      listenable: Listenable.merge([push.needsAsk, GuidedSetup.active, PaywallState.isOpen]),
      builder: (context, _) {
        final paywallOpen = PaywallState.active;
        final preChatClear =
            signInDone &&
            !consent &&
            !GuidedSetup.active.value &&
            nameKnown &&
            !name &&
            valueIntroKnown &&
            goalPickerKnown &&
            !valueIntro &&
            !goalPicker;
        final heardFrom =
            preChatClear &&
            orgsReady &&
            !suppressSecondary &&
            !paywallOpen &&
            heardFromNeeded;
        final ask =
            preChatClear &&
            orgsReady &&
            !suppressSecondary &&
            !paywallOpen &&
            !heardFrom &&
            notifyTrigger != null &&
            push.needsAsk.value;
        // Apple's tracking prompt (D-589) waits until none of these pages is up, nor sign-in.
        final clear =
            preChatClear &&
            orgsReady &&
            !postValueOffer &&
            !paywallOpen &&
            !heardFrom &&
            !ask;
        final covered =
            consent ||
            (!GuidedSetup.active.value &&
                (name || valueIntro || goalPicker || heardFrom || ask));
        FirstRunOverlayState.covered = covered;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;
          ref.read(trackingPermissionProvider.notifier).firstRunClear(clear);
          if (orgsReady && GuestPreviewState.completedGuestTurn) {
            final org = ref.read(currentOrgProvider);
            final claimId = InstallTracker.deviceClaimId;
            final backend = ref.read(backendProvider);
            if (org != null && claimId != null && claimId.length >= 16 && backend is SupabaseBackend) {
              GuestPreviewState.reset();
              unawaited(
                backend.api.api.dio
                    .post<Object?>(
                      '/v1/guest/link',
                      data: {'org_id': org.id, 'device_claim_id': claimId},
                    )
                    .then((_) {}, onError: (_) {}),
              );
            }
          }
          if (preChatClear && orgsReady && postValueOffer && !paywallOpen) {
            ref.read(firstRunPaywallLauncherProvider).maybeLaunch(preChatClear: true);
          } else if (clear) {
            // If the visitor clicked a paid plan on casama.ai/pricing (?plan=plus|pro|max), open
            // the paywall on that tier once sign-in and consent are clear (§3.1).
            unawaited(ref.read(pricingHandoffProvider).openPendingPricingPlan());
            // D-702: Session 2+ frequency-capped app_open paywall for Free workspaces.
            ref.read(appOpenPaywallLauncherProvider).maybeLaunch(clear: true);
          }
        });
        if (consent) {
          return Stack(children: [ExcludeSemantics(child: child), _cover(context, const AiConsentStep())]);
        }
        if (GuidedSetup.active.value) return child;
        return Stack(
        children: [
          ExcludeSemantics(excluding: covered, child: child),
          if (name)
            _cover(context, const NameStep())
          else if (valueIntro)
            _cover(context, const ValueIntroStep())
          else if (goalPicker)
            _cover(context, const GoalPickerStep())
          else if (heardFrom)
            _cover(context, const HeardFromStep())
          else if (ask)
            _cover(
              context,
              ValueListenableBuilder<bool>(
                valueListenable: push.webBlocked,
                builder: (context, blocked, _) => NotificationsPrimer(
                  onEnable: push.enable,
                  onLater: push.snooze,
                  blocked: blocked,
                  trigger: notifyTrigger,
                ),
              ),
            ),
        ],
      );
      },
    );
  }
}

/// Phones: a tap outside the text field being typed in puts the keyboard away, as people expect
/// (Flutter keeps it open on touch). Buttons and other fields still get their taps first, so this
/// only fires on empty space and plain content. Mouse clicks are left alone: desktop fields
/// already handle that, and moving focus there would break shortcuts.
class _DismissKeyboard extends StatelessWidget {
  const _DismissKeyboard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.translucent,
    onTapUp: (details) {
      if (details.kind != PointerDeviceKind.touch) return;
      final focus = FocusManager.instance.primaryFocus;
      if (focus?.context?.findAncestorWidgetOfExactType<EditableText>() != null) focus!.unfocus();
    },
    child: child,
  );
}
