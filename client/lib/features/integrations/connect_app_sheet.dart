import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/sign_in_sheet.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/bottom_padding.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/glow_button.dart';
import 'app_accounts.dart';
import 'app_logo.dart';
import 'integrations_screen.dart';
import 'provider_setup.dart';
import '../../core/analytics.dart';
import '../../core/link_browser.dart';

/// Opens the connect flow for a built-in app. Returns the connection when it worked.
Future<Integration?> showConnectApp(
  BuildContext context,
  CatalogApp app, {
  Integration? reconnect,
  bool addAnother = false,
  String? reconnectAccountId,
  String source = 'browse',
}) =>
    showAdaptiveSheet<Integration>(
      context: context,
      dialogMaxWidth: 520,
      contentPadsBottom: true,
      builder: (_) => ConnectAppSheet(
        app: app,
        reconnect: reconnect,
        addAnother: addAnother,
        reconnectAccountId: reconnectAccountId,
        source: source,
      ),
    );

enum _Step { intro, waiting, connecting, success, duplicate, failed }

/// Connecting one app, start to finish: what it does, how to sign in (one click, or an API key
/// with steps), waiting for the browser sign-in, then choosing which bots get it.
class ConnectAppSheet extends ConsumerStatefulWidget {
  const ConnectAppSheet({
    super.key,
    required this.app,
    this.reconnect,
    this.addAnother = false,
    this.reconnectAccountId,
    this.source = 'browse',
  });
  final CatalogApp app;
  final Integration? reconnect;
  final bool addAnother;
  final String? reconnectAccountId;
  final String source;

  @override
  ConsumerState<ConnectAppSheet> createState() => _ConnectAppSheetState();
}

class _ConnectAppSheetState extends ConsumerState<ConnectAppSheet> {
  late CatalogAppAuthEnum _method;
  var _step = _Step.intro;
  // A new connection for an app the workspace already has: offer that one first; signing in
  // again is only for a second account (a second tap on Connect made duplicates).
  late var _another = widget.addAnother;
  final _key = TextEditingController();
  final _label = TextEditingController();
  var _showKey = false;
  var _forceEphemeral = false;
  String? _authorizeUrl;
  String? _flowId;
  String? _accountId;
  IntegrationAccount? _connectedAccount;
  String? _duplicateMessage;
  // Composio's managed sign-in: the workspace's Composio connection, the app's slug there, and how
  // many of its accounts were signed in before the browser opened (null: couldn't tell).
  Integration? _hub;
  String? _slug;
  int? _baseline;
  // Looked up while mounted: dispose can't look up ancestors.
  BuildContext? _rootContext;
  ProviderContainer? _container;
  String _connectedMessage = '';
  String? _error;
  Integration? _result;
  final _bots = <String>{};
  Timer? _poll;
  late final AppLifecycleListener _lifecycle;

  CatalogApp get app => widget.app;

  @override
  void initState() {
    super.initState();
    // One click when it works on this server; otherwise the next way in.
    final usable = app.auth.where((m) => m != CatalogAppAuthEnum.oauth || app.oauthAvailable).toList();
    _method = usable.isNotEmpty ? usable.first : app.auth.first;
    // A sign-in that just finished elsewhere must count as connected here (see _another).
    if (widget.reconnect == null) Future.microtask(() => mounted ? ref.invalidate(integrationsProvider) : null);
    // Coming back from the browser: check straight away instead of waiting for the next poll.
    _lifecycle = AppLifecycleListener(onResume: () {
      if (_step == _Step.waiting) _check();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Where a toast can still show after this sheet closes.
    _rootContext = Navigator.maybeOf(context, rootNavigator: true)?.context;
    _container = ProviderScope.containerOf(context, listen: false);
    _connectedMessage = context.l10n.appConnected(app.name);
  }

  @override
  void dispose() {
    _poll?.cancel();
    // Closed while the person is still signing in (in another tab or app): keep checking for a few
    // minutes, so the connection still shows up once the sign-in finishes.
    final flow = _flowId;
    final container = _container;
    if (_step == _Step.waiting) {
      Analytics.log('connection_failed', {'app_id': app.id, 'method': _method.value, 'reason': 'cancelled'});
      if (container != null) {
        try {
          unawaited(
            container.read(backendProvider).recordFunnelEvent(
              event: RecordFunnelEventRequestEventEnum.connectionFailed,
              orgId: container.read(currentOrgProvider)?.id,
              source: app.id,
              detail: '${app.id}:cancelled',
            ),
          );
        } catch (_) {}
      }
    }
    if (container != null && flow != null && _step == _Step.waiting) finishInBackground(container, flow);
    final hub = _hub, slug = _slug;
    if (container != null && hub != null && slug != null && _step == _Step.waiting) {
      watchProviderSignIn(
        container,
        hubId: hub.id,
        slug: slug,
        baseline: _baseline,
        message: _connectedMessage,
        toastContext: _rootContext,
      );
    }
    _lifecycle.dispose();
    _key.dispose();
    _label.dispose();
    super.dispose();
  }

  bool get _isReconnect => widget.reconnect != null || widget.reconnectAccountId != null;

  bool get _isAdditionalAccount {
    if (_isReconnect) return false;
    if (_another || widget.addAnother) return true;
    final counts = ref.read(connectedAccountCountByAppProvider);
    return (counts[app.id] ?? 0) > 0;
  }

  Future<void> _connect() async {
    if (_step == _Step.connecting) return;
    final org = ref.read(currentOrgProvider);
    if (org == null) return;
    _poll?.cancel();
    _poll = null;
    setState(() {
      _step = _Step.connecting;
      _error = null;
      _duplicateMessage = null;
      _hub = null;
      _accountId = null;
      _connectedAccount = null;
    });
    final isAdditional = _isAdditionalAccount;
    // The connect funnel (F4). The server reports the outcome it sees; this side reports what it can't.
    Analytics.log('connection_started', {
      'app_id': app.id,
      'method': _method.value,
      'reconnect': _isReconnect,
      'is_additional': isAdditional,
      'source': widget.source,
    });
    try {
      final labelText = _label.text.trim();
      final r = await ref.read(backendProvider).connectApp(
            org.id,
            appId: app.id,
            method: _method.value,
            apiKey: _method == CatalogAppAuthEnum.apiKey ? _key.text.trim() : null,
            integrationId: widget.reconnect?.id,
            returnToApp: signInSheetAvailable,
            addAnother: isAdditional,
            reconnectAccountId: widget.reconnectAccountId,
            label: labelText.isNotEmpty ? labelText : null,
          );
      if (!mounted) return;
      switch (r.status) {
        // Composio's managed sign-in (D-130): poll exact account_id when available, or fall back to baseline count.
        case ConnectAppResponseStatusEnum.authorize when r.flowId == null && r.integration != null:
          _authorizeUrl = r.authorizeUrl;
          _hub = r.integration;
          _slug = app.composio ?? app.id;
          _accountId = r.accountId;
          if (_accountId == null) {
            _baseline = await connectedAccountsNow(ref.read(backendProvider), _hub!.id, _slug!);
          }
          if (!mounted) return;
          setState(() => _step = _Step.waiting);
          _poll?.cancel();
          _poll = Timer.periodic(const Duration(seconds: 2), (_) => _check());
          unawaited(_openSignIn());
        case ConnectAppResponseStatusEnum.authorize:
          _authorizeUrl = r.authorizeUrl;
          _flowId = r.flowId;
          setState(() => _step = _Step.waiting);
          _poll?.cancel();
          _poll = Timer.periodic(const Duration(seconds: 2), (_) => _check());
          unawaited(_openSignIn());
        case ConnectAppResponseStatusEnum.connected:
          final integration = r.integration;
          if (integration != null) {
            _succeed(integration);
          } else {
            _fail(context.l10n.connectFailedTitle);
          }
        case ConnectAppResponseStatusEnum.error:
          _fail(r.error ?? r.integration?.error);
      }
    } catch (e) {
      final rawCode = problemOf(e)?.code;
      final reason = (rawCode != null && rawCode.isNotEmpty)
          ? rawCode.toLowerCase().replaceAll(RegExp(r'[^a-z0-9_]+'), '_')
          : 'exception';
      Analytics.log('connection_failed', {'app_id': app.id, 'method': _method.value, 'reason': reason});
      unawaited(
        ref.read(backendProvider).recordFunnelEvent(
          event: RecordFunnelEventRequestEventEnum.connectionFailed,
          orgId: org.id,
          source: app.id,
          detail: '${app.id}:$reason',
        ),
      );
      if (mounted) _fail(errorText(context, e));
    }
  }

  static const _ephemeralOnAddAnother = {'github', 'linear', 'notion', 'slack', 'zoho_apps'};

  Future<void> _openSignIn() async {
    final url = _authorizeUrl;
    if (url == null) return;
    final ephemeral =
        _forceEphemeral || (_isAdditionalAccount && _ephemeralOnAddAnother.contains(app.id));
    // On phones this is the sign-in sheet, which closes itself at the end: check straight away
    // instead of waiting for the next poll. Closed early, this stays on "waiting", where
    // "Open the sign-in page again" is.
    final r = await openSignIn(url, ephemeral: ephemeral);
    if (mounted && r != SignInSheetResult.browser) _check();
  }

  var _checking = false;
  Future<void> _check() async {
    if (_hub != null) return _checkManaged();
    final id = _flowId;
    if (id == null || _checking || _step != _Step.waiting) return;
    _checking = true;
    try {
      final s = await ref.read(backendProvider).connectStatus(id);
      if (!mounted) return;
      switch (s.status) {
        case ConnectFlowStatusStatusEnum.connected:
          final integration = s.integration;
          if (integration != null) {
            _succeed(integration);
          } else {
            _fail(context.l10n.connectFailedTitle);
          }
        case ConnectFlowStatusStatusEnum.error:
          _fail(s.error);
        case ConnectFlowStatusStatusEnum.expired:
          Analytics.log('connection_failed', {'app_id': app.id, 'method': _method.value, 'reason': 'expired'});
          unawaited(
            ref.read(backendProvider).recordFunnelEvent(
              event: RecordFunnelEventRequestEventEnum.connectionFailed,
              orgId: ref.read(currentOrgProvider)?.id,
              source: app.id,
              detail: '${app.id}:expired',
            ),
          );
          _fail(context.l10n.connectFailedTitle);
        case ConnectFlowStatusStatusEnum.pending:
          break;
      }
    } catch (_) {
      // A missed poll is fine; the next one will try again.
    } finally {
      _checking = false;
    }
  }

  /// Composio's sign-in: polls exact account_id when available, with legacy baseline fallback.
  Future<void> _checkManaged() async {
    final hub = _hub, slug = _slug;
    if (hub == null || slug == null || _checking || _step != _Step.waiting) return;
    _checking = true;
    try {
      final backend = ref.read(backendProvider);
      if (_accountId != null) {
        final s = await backend.integrationAccountStatus(hub.id, _accountId!);
        if (!mounted || _step != _Step.waiting) return;
        switch (s.status) {
          case AccountConnectStatusStatusEnum.pending:
            return;
          case AccountConnectStatusStatusEnum.duplicate:
            _poll?.cancel();
            setState(() {
              _duplicateMessage = s.message ?? context.l10n.accountAlreadyConnectedMessage(app.name);
              _step = _Step.duplicate;
            });
            return;
          case AccountConnectStatusStatusEnum.error:
            _fail(s.error ?? context.l10n.connectFailedTitle);
            return;
          case AccountConnectStatusStatusEnum.connected:
            _poll?.cancel();
            _connectedAccount = s.account;
            await backend.testIntegration(hub.id).then<void>((_) {}, onError: (_) {});
            final org = ref.read(currentOrgProvider);
            final fresh = org == null
                ? null
                : (await backend.integrations(org.id).catchError((_) => const <Integration>[]))
                    .where((i) => i.id == hub.id)
                    .firstOrNull;
            if (!mounted) return;
            ref.invalidate(providerAccountsProvider(hub.id));
            ref.invalidate(allHubAccountsProvider);
            ref.invalidate(connectedAppGroupsProvider);
            showSuccess(context, context.l10n.appConnected(app.name));
            await _succeed(fresh ?? hub);
            return;
        }
      }
      final now = connectedAccounts(await backend.providerAccounts(hub.id), slug);
      if (!mounted || _step != _Step.waiting || now <= (_baseline ?? 0)) return;
      _poll?.cancel();
      // List the new app's tools now, then show the connection as it is after that.
      await backend.testIntegration(hub.id).then<void>((_) {}, onError: (_) {});
      final org = ref.read(currentOrgProvider);
      final fresh = org == null
          ? null
          : (await backend.integrations(org.id).catchError((_) => const <Integration>[])).where((i) => i.id == hub.id).firstOrNull;
      if (!mounted) return;
      ref.invalidate(providerAccountsProvider(hub.id));
      ref.invalidate(allHubAccountsProvider);
      ref.invalidate(connectedAppGroupsProvider);
      showSuccess(context, context.l10n.appConnected(app.name));
      await _succeed(fresh ?? hub);
    } catch (_) {
      // A missed check is fine; the next one will try again.
    } finally {
      _checking = false;
    }
  }

  Future<void> _succeed(Integration i) async {
    _poll?.cancel();
    Haptic.confirm();
    final bots = await ref.read(botsProvider.future).catchError((_) => const <Bot>[]);
    if (!mounted) return;
    final isAdditional = _isAdditionalAccount;
    setState(() {
      _result = i;
      _step = _Step.success;
      _bots.clear();
      if (_isReconnect) {
        _bots.addAll(_connectedAccount?.botIds ?? i.botIds ?? const []);
      } else if (isAdditional && bots.length >= 2) {
        // Decision 3: when adding a 2nd+ account in a multi-bot workspace, leave unchecked so a
        // personal inbox isn't accidentally shared with work/support bots.
      } else {
        _bots.addAll(bots.map((b) => b.id));
      }
    });
    ref.invalidate(integrationsProvider);
    ref.invalidate(allHubAccountsProvider);
    ref.invalidate(connectedAppGroupsProvider);
  }

  void _fail(String? message) {
    _poll?.cancel();
    // A failure can still leave a connection behind (saved, then its first check failed): reload,
    // so Retry offers that one instead of signing in again and making a duplicate.
    ref.invalidate(integrationsProvider);
    setState(() {
      _error = message;
      _step = _Step.failed;
    });
  }

  /// Done was tapped and its saves are running: a second tap must not pop a second route (the
  /// page under the sheet), which left a black screen with nothing to go back to.
  var _finishing = false;

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    final i = _result!;
    final backend = ref.read(backendProvider);
    final labelText = _label.text.trim();
    if (_connectedAccount != null) {
      if (labelText.isNotEmpty) {
        await runGuarded(
          context,
          () => backend.updateIntegrationAccount(i.id, _connectedAccount!.id, label: labelText),
        );
      }
      if (!mounted) return;
      await runGuarded(
        context,
        () => backend.setIntegrationAccountBots(i.id, _connectedAccount!.id, botIds: _bots.toList()),
      );
      for (final b in ref.read(botsProvider).value ?? const <Bot>[]) {
        ref.invalidate(botIntegrationIdsProvider(b.id));
      }
    } else {
      if (labelText.isNotEmpty) {
        await runGuarded(
          context,
          () => backend.updateDirectIntegrationAccount(i.id, accountLabel: labelText),
        );
      }
      final had = (i.botIds ?? const []).toSet();
      for (final b in ref.read(botsProvider).value ?? const <Bot>[]) {
        final want = _bots.contains(b.id);
        if (want != had.contains(b.id)) {
          if (!mounted) return;
          await runGuarded(context, () => backend.setBotIntegration(b.id, i.id, want));
          ref.invalidate(botIntegrationIdsProvider(b.id));
        }
      }
    }
    ref.invalidate(integrationsProvider);
    ref.invalidate(allHubAccountsProvider);
    ref.invalidate(connectedAppGroupsProvider);
    ref.invalidate(hubAppsProvider);
    if (mounted) popIfCurrent(context, i);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: AppMotion.of(context, AppMotion.duration),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: AppMotion.of(context, AppMotion.duration),
        transitionBuilder: (child, a) => FadeTransition(
          opacity: a,
          child: SlideTransition(position: Tween(begin: const Offset(0, 0.04), end: Offset.zero).animate(a), child: child),
        ),
        child: KeyedSubtree(
          key: ValueKey(_step),
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.lg, AppSpace.lg, BottomPadding.of(context, minimum: AppSpace.lg)),
            child: switch (_step) {
              _Step.intro || _Step.connecting => _intro(context),
              _Step.waiting => _waiting(context),
              _Step.success => _success(context),
              _Step.duplicate => _duplicate(context),
              _Step.failed => _failed(context),
            },
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, {String? subtitle}) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        AppLogo(appId: app.id, name: app.name, color: app.color, size: 72, glow: true),
        const SizedBox(height: AppSpace.md),
        Text(widget.reconnect != null ? '${context.l10n.reconnect} ${app.name}' : app.name, style: context.textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: 4),
        Text(subtitle ?? app.description, textAlign: TextAlign.center, style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
      ],
    );
  }

  /// The app is connected here already (directly or via hub): show existing accounts and offer
  /// using/managing them or deliberately adding another account.
  Widget _alreadyConnected(BuildContext context, ConnectedAppGroup group) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final primaryIntegration = group.accounts.first.direct ?? group.accounts.first.hub;
    return Column(
      key: const Key('connectAppExisting'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(context, subtitle: l10n.appAlreadyConnected(app.name)),
        const SizedBox(height: AppSpace.md),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.sm),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.tile),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final a in group.accounts.take(4))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.circleCheck,
                        size: 14,
                        color: a.hasError ? context.appColors.negative : context.appColors.positive,
                      ),
                      const SizedBox(width: AppSpace.xs),
                      Expanded(
                        child: Text(
                          a.summary(context.l10n),
                          style: context.textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        if (primaryIntegration != null)
          GlowButton.icon(
            key: const Key('connectAppUseExisting'),
            style: GlowButton.glow(context).copyWith(minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52))),
            onPressed: () => _succeed(primaryIntegration),
            icon: const Icon(LucideIcons.check, size: 18),
            label: Text(l10n.useConnection),
          ),
        const SizedBox(height: AppSpace.xs),
        TextButton(
          key: const Key('connectAppAnother'),
          style: TextButton.styleFrom(foregroundColor: scheme.onSurfaceVariant),
          onPressed: () => setState(() => _another = true),
          child: Text(l10n.addAnotherAccount),
        ),
      ],
    );
  }

  Widget _intro(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final brand = brandColor(app.color, scheme.primary);
    final busy = _step == _Step.connecting;
    final oauthBlocked = _method == CatalogAppAuthEnum.oauth && !app.oauthAvailable;
    final keyOk = _method != CatalogAppAuthEnum.apiKey || _key.text.trim().length >= 8;
    final existingGroup = _isReconnect || _another || busy
        ? null
        : (ref.watch(connectedAppGroupsProvider).value ?? const <ConnectedAppGroup>[])
            .where((g) => g.key == app.id)
            .firstOrNull;
    if (existingGroup != null) return _alreadyConnected(context, existingGroup);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(context),
        const SizedBox(height: AppSpace.lg),
        // What it can do, at a glance.
        Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: brand.withValues(alpha: context.isDark ? 0.14 : 0.07),
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: brand.withValues(alpha: 0.18)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.whatBotsCanDo, style: context.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: AppSpace.xs),
              for (final c in app.capabilities)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      Icon(LucideIcons.circleCheck, size: 16, color: context.appColors.positive),
                      const SizedBox(width: AppSpace.xs),
                      Expanded(child: Text(c, style: context.textTheme.bodyMedium)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        if (app.note != null) ...[
          const SizedBox(height: AppSpace.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.info, size: 16, color: scheme.onSurfaceVariant),
              const SizedBox(width: AppSpace.xs),
              Expanded(child: Text(app.note!, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant))),
            ],
          ),
        ],
        const SizedBox(height: AppSpace.lg),
        if (app.auth.length > 1) ...[
          SegmentedButton<CatalogAppAuthEnum>(
            key: const Key('connectMethod'),
            showSelectedIcon: false,
            segments: [
              for (final m in app.auth)
                ButtonSegment(
                  value: m,
                  icon: Icon(switch (m) {
                    CatalogAppAuthEnum.oauth => LucideIcons.logInDir,
                    CatalogAppAuthEnum.apiKey => LucideIcons.keyRound,
                    CatalogAppAuthEnum.none => LucideIcons.zap,
                    CatalogAppAuthEnum.managed => LucideIcons.logInDir,
                  }, size: 16),
                  label: Text(switch (m) {
                    CatalogAppAuthEnum.oauth => l10n.signInTab,
                    CatalogAppAuthEnum.apiKey => l10n.authApiKey,
                    CatalogAppAuthEnum.none => l10n.authNone,
                    CatalogAppAuthEnum.managed => l10n.connectManaged,
                  }),
                ),
            ],
            selected: {_method},
            onSelectionChanged: busy ? null : (v) => setState(() => _method = v.first),
          ),
          const SizedBox(height: AppSpace.md),
        ],
        if (_method == CatalogAppAuthEnum.apiKey) ..._keyFields(context),
        if (oauthBlocked) _adminSetup(context),
        if (_method == CatalogAppAuthEnum.managed) ...[
          Text(l10n.connectManagedHelp(app.name), textAlign: TextAlign.center, style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: AppSpace.md),
        ],
        if (_method == CatalogAppAuthEnum.none) ...[
          Text(l10n.connectNoSignIn, textAlign: TextAlign.center, style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: AppSpace.md),
        ],
        GlowButton.icon(
          key: const Key('connectAppSubmit'),
          style: GlowButton.glow(context, color: _method == CatalogAppAuthEnum.oauth ? brand : null).copyWith(
            minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
          ),
          onPressed: busy || oauthBlocked || !keyOk ? null : _connect,
          icon: busy
              ? SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Theme.of(context).colorScheme.onSurfaceVariant))
              : Icon(_method == CatalogAppAuthEnum.oauth ? LucideIcons.arrowUpRight : LucideIcons.plug, size: 18),
          label: Text(busy
              ? l10n.connectingLabel
              : (_method == CatalogAppAuthEnum.oauth ? l10n.continueWith(app.name) : (_method == CatalogAppAuthEnum.managed ? l10n.connectManaged : l10n.connect))),
        ),
        const SizedBox(height: AppSpace.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(LucideIcons.shieldCheck, size: 14, color: scheme.onSurfaceVariant),
            const SizedBox(width: 6),
            Flexible(child: Text(l10n.privacyNote, textAlign: TextAlign.center, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant))),
          ],
        ),
      ],
    );
  }

  List<Widget> _keyFields(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final help = app.apiKey;
    return [
      if (help != null) ...[
        for (final (i, step) in help.steps.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: scheme.primary.withValues(alpha: 0.12), shape: BoxShape.circle),
                  child: Text('${i + 1}', style: context.textTheme.labelSmall?.copyWith(color: scheme.primary, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: AppSpace.sm),
                Expanded(child: Padding(padding: const EdgeInsets.only(top: 1), child: Text(step, style: context.textTheme.bodyMedium))),
              ],
            ),
          ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            key: const Key('openKeyPage'),
            onPressed: () => openWebLink(Uri.parse(help.url)),
            icon: const Icon(LucideIcons.externalLink, size: 16),
            label: Text(l10n.openApp(app.name)),
          ),
        ),
        const SizedBox(height: AppSpace.xs),
      ],
      TextField(
        key: const Key('appApiKey'),
        controller: _key,
        obscureText: !_showKey,
        textInputAction: TextInputAction.done,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          labelText: help?.label ?? l10n.authApiKey,
          hintText: help?.placeholder,
          prefixIcon: const Icon(LucideIcons.keyRound, size: 20),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: l10n.pasteLabel,
                icon: const Icon(LucideIcons.clipboardPaste, size: 18),
                onPressed: () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  if (data?.text != null) setState(() => _key.text = data!.text!.trim());
                },
              ),
              IconButton(
                tooltip: _showKey ? l10n.hide : l10n.show,
                icon: Icon(_showKey ? LucideIcons.eyeOff : LucideIcons.eye, size: 18),
                onPressed: () => setState(() => _showKey = !_showKey),
              ),
            ],
          ),
        ),
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _key.text.trim().length >= 8 ? _connect() : null,
      ),
      const SizedBox(height: AppSpace.md),
    ];
  }

  Widget _adminSetup(BuildContext context) {
    final l10n = context.l10n;
    final catalog = ref.watch(appCatalogProvider).value;
    final uri = catalog?.redirectUri;
    final host = uri == null ? null : Uri.tryParse(uri);
    final insecure = host != null && host.scheme == 'http' && !const {'localhost', '127.0.0.1', '::1'}.contains(host.host);
    final hubs = [
      for (final id in _hubIds)
        ...?catalog?.apps.where((a) => a.id == id && a.id != app.id && a.oauthAvailable && a.auth.contains(CatalogAppAuthEnum.oauth)),
    ];
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpace.md),
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: context.appColors.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.tile),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(LucideIcons.wrench, size: 16, color: context.appColors.warning),
            const SizedBox(width: AppSpace.xs),
            // A server on plain http (a LAN address while testing) can't take sign-ins: providers
            // only send people back to an https address. Say that, not "an admin must set up".
            Expanded(child: Text(insecure ? l10n.oauthNeedsHttps(app.name, host.origin) : l10n.adminSetupNeeded(app.name), style: context.textTheme.bodyMedium)),
          ]),
          if (uri != null && !insecure) ...[
            const SizedBox(height: AppSpace.xs),
            SelectableText(l10n.adminSetupRedirect(uri), style: context.textTheme.bodySmall),
          ],
          if (hubs.isNotEmpty) ...[
            const SizedBox(height: AppSpace.sm),
            Text(l10n.connectThroughHub(app.name), style: context.textTheme.bodyMedium),
            const SizedBox(height: AppSpace.xs),
            Wrap(
              spacing: AppSpace.xs,
              runSpacing: AppSpace.xs,
              children: [
                for (final hub in hubs)
                  ActionChip(
                    key: Key('connectVia_${hub.id}'),
                    avatar: AppLogo(appId: hub.id, name: hub.name, color: hub.color, size: 18),
                    label: Text(hub.name),
                    onPressed: () {
                      final nav = Navigator.of(context);
                      final root = nav.context;
                      // A second tap would pop the page under the sheet too.
                      if (!popIfCurrent(context)) return;
                      showConnectApp(root, hub);
                    },
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Hubs (packages/domain HUB_APPS) that sign in here with one click: the way in when this app's
  /// own sign-in isn't set up on the server.
  static const _hubIds = ['composio', 'pipedream', 'zapier'];

  Widget _waiting(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: SizedBox(
            width: 112,
            height: 112,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 104,
                  height: 104,
                  child: CircularProgressIndicator(strokeWidth: 3, color: brandColor(app.color, scheme.primary).withValues(alpha: 0.8)),
                ),
                AppLogo(appId: app.id, name: app.name, color: app.color, size: 64),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        Text(l10n.finishSignIn(app.name), textAlign: TextAlign.center, style: context.textTheme.titleLarge),
        const SizedBox(height: AppSpace.xs),
        Text(l10n.finishSignInHelp(app.name), textAlign: TextAlign.center, style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
        const SizedBox(height: AppSpace.lg),
        OutlinedButton.icon(
          key: const Key('reopenSignIn'),
          onPressed: _openSignIn,
          icon: const Icon(LucideIcons.externalLink, size: 16),
          label: Text(l10n.reopenSignIn),
        ),
        const SizedBox(height: AppSpace.xs),
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
      ],
    );
  }

  Widget _success(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final i = _result!;
    final bots = ref.watch(botsProvider).value ?? const <Bot>[];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.6, end: 1),
            duration: AppMotion.of(context, const Duration(milliseconds: 520)),
            curve: Curves.elasticOut,
            builder: (_, v, child) => Transform.scale(scale: v, child: child),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                AppLogo(appId: app.id, name: app.name, color: app.color, size: 72, glow: true),
                PositionedDirectional(
                  end: -6,
                  bottom: -6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: context.appColors.positive, shape: BoxShape.circle, border: Border.all(color: scheme.surface, width: 3)),
                    child: const Icon(LucideIcons.check, size: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Text(
          (_connectedAccount?.accountIdentifier ?? i.accountIdentifier) != null
              ? l10n.accountIdentityConnected(_connectedAccount?.accountIdentifier ?? i.accountIdentifier!)
              : l10n.appConnected(app.name),
          key: const Key('appConnected'),
          textAlign: TextAlign.center,
          style: context.textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(l10n.appToolsReady(i.tools.length), textAlign: TextAlign.center, style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
        if (_isAdditionalAccount || _connectedAccount != null) ...[
          const SizedBox(height: AppSpace.md),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            alignment: WrapAlignment.center,
            children: [
              for (final chip in const ['Work', 'Personal', 'Team', 'Client'])
                ChoiceChip(
                  key: Key('labelChip_$chip'),
                  label: Text(chip),
                  selected: _label.text.trim().toLowerCase() == chip.toLowerCase(),
                  onSelected: (_) => setState(() => _label.text = chip),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.xs),
          TextField(
            key: const Key('connectAccountLabel'),
            controller: _label,
            maxLength: 40,
            keyboardType: TextInputType.text,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: l10n.accountLabelOptionalField,
              hintText: l10n.accountLabelHint,
              counterText: '',
            ),
            onChanged: (_) => setState(() {}),
          ),
        ],
        if (bots.isNotEmpty) ...[
          const SizedBox(height: AppSpace.lg),
          Text(l10n.whichBots, style: context.textTheme.titleSmall),
          Text(l10n.whichBotsHelp, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              for (final b in bots)
                FilterChip(
                  key: Key('grant-${b.id}'),
                  avatar: BotAvatar(name: b.name, avatar: b.avatarUrl, size: 22, animate: false),
                  label: Text(b.name),
                  selected: _bots.contains(b.id),
                  showCheckmark: false,
                  onSelected: (v) => setState(() => v ? _bots.add(b.id) : _bots.remove(b.id)),
                ),
            ],
          ),
        ],
        const SizedBox(height: AppSpace.lg),
        GlowButton(
          key: const Key('connectDone'),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
          onPressed: _finishing ? null : _finish,
          child: Text(l10n.doneLabel),
        ),
      ],
    );
  }

  Widget _duplicate(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return Column(
      key: const Key('connectAppDuplicate'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(context, subtitle: _duplicateMessage ?? l10n.accountAlreadyConnectedMessage(app.name)),
        const SizedBox(height: AppSpace.lg),
        GlowButton.icon(
          key: const Key('tryDifferentAccount'),
          style: GlowButton.glow(context).copyWith(minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52))),
          onPressed: () {
            _forceEphemeral = true;
            _connect();
          },
          icon: const Icon(LucideIcons.userPlus, size: 18),
          label: Text(l10n.tryDifferentAccount),
        ),
        const SizedBox(height: AppSpace.xs),
        TextButton(
          key: const Key('duplicateDone'),
          style: TextButton.styleFrom(foregroundColor: scheme.onSurfaceVariant),
          onPressed: () => popIfCurrent(context),
          child: Text(l10n.doneLabel),
        ),
      ],
    );
  }

  Widget _failed(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(context, subtitle: ''),
        const SizedBox(height: AppSpace.md),
        Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: scheme.errorContainer.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(AppRadius.tile),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.triangleAlert, size: 18, color: scheme.error),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.connectFailedTitle, style: context.textTheme.titleSmall),
                    if ((_error ?? '').isNotEmpty) SelectableText(_error!, key: const Key('connectError'), style: context.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        GlowButton(
          key: const Key('connectRetry'),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
          onPressed: () => setState(() => _step = _Step.intro),
          child: Text(l10n.retry),
        ),
      ],
    );
  }
}

/// Polls a connect flow after its sheet closed, for up to three minutes, and refreshes the
/// workspace's connections once it finishes.
void finishInBackground(ProviderContainer container, String flowId, {Duration every = const Duration(seconds: 3), int tries = 60}) {
  var left = tries;
  Timer.periodic(every, (t) async {
    if (--left < 0) return t.cancel();
    try {
      final s = await container.read(backendProvider).connectStatus(flowId);
      if (s.status == ConnectFlowStatusStatusEnum.pending) return;
      t.cancel();
      if (s.status == ConnectFlowStatusStatusEnum.connected) container.invalidate(integrationsProvider);
    } catch (_) {
      // Try again on the next tick.
    }
  });
}

/// Pops the route [context] is in, only while it is the top one, and says whether it did. A sheet
/// stays mounted during its closing animation, so a late second pop from it would close whatever
/// is under it instead; on the first page that empties the navigator and leaves a black screen.
bool popIfCurrent<T>(BuildContext context, [T? result]) {
  final route = ModalRoute.of(context);
  if (route == null || !route.isCurrent) return false;
  Navigator.of(context).pop(result);
  return true;
}
