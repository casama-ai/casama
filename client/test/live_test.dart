import 'dart:async';

import 'package:dio/dio.dart' show DioException, RequestOptions, Response;
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show RTCPeerConnection;
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:casama/features/app_lock/app_lock.dart';
import 'package:casama/core/live.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/chat_screen.dart';
import 'package:casama/features/computer/computer_screen.dart';
import 'package:casama/features/computer/computers_screen.dart';
import 'package:casama/features/computer/live_view_screen.dart';
import 'package:casama/features/inbox/inbox_screen.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/ui/bot_avatar.dart';
import 'package:casama_sdk/casama_sdk.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';
import 'fake_unlockers.dart';
import 'fake_live.dart';
import 'package:casama/l10n/delegates.dart';

Widget liveHarness(FakeBackend backend, FakeLiveConnector live, Widget child) => ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), unlockersProvider.overrideWithValue(FakeUnlockers()), liveConnectorProvider.overrideWithValue(live)],
      child: MaterialApp(
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    );

TakeoverRequest takeoverFor() => TakeoverRequest(
      id: 'tk1',
      botId: botId,
      runId: runId,
      computerId: computerId,
      reason: 'Please sign in to the site',
      status: TakeoverRequestStatusEnum.pending,
      note: null,
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
      createdAt: DateTime.now(),
    );

void main() {
  group('peer connection settings', () {
    test('no TCP host candidates, and one ICE server entry per address', () {
      final session = StreamSession(
        signalingUrl: 'ws://localhost/s',
        token: 't',
        mode: StreamMode.control,
        expiresAt: DateTime(2030),
        iceServers: [
          IceServer(
            urls: const ['turn:h:3478?transport=udp', 'turn:h:3478?transport=tcp', 'turns:h:5349?transport=tcp'],
            username: 'u',
            credential: 'c',
          ),
        ],
        iceTransportPolicy: StreamSessionIceTransportPolicyEnum.relay,
        screenshotUrl: 'http://localhost/shot',
      );
      final config = liveRtcConfig(session);
      // A listening TCP socket is what raises the Windows Firewall prompt (build 128, N-W2).
      expect(config['tcpCandidatePolicy'], 'disabled');
      expect(config['iceTransportPolicy'], 'relay');
      final servers = config['iceServers'] as List;
      // The Windows plugin keeps only the last address of an entry.
      expect(servers.map((s) => (s as Map)['urls']), [
        'turn:h:3478?transport=udp',
        'turn:h:3478?transport=tcp',
        'turns:h:5349?transport=tcp',
      ]);
      expect(servers.every((s) => (s as Map)['username'] == 'u' && s['credential'] == 'c'), isTrue);
    });

    test('signaling ws.ready failure falls back quietly without leaking an uncaught error (CASAMA-APP-6M)', () async {
      final session = StreamSession(
        signalingUrl: 'wss://example.invalid/ws?token=secret-token',
        token: 'secret-token',
        mode: StreamMode.control,
        expiresAt: DateTime(2030),
        iceServers: const [],
        iceTransportPolicy: StreamSessionIceTransportPolicyEnum.relay,
        screenshotUrl: 'http://localhost/shot',
      );
      final errors = <Object>[];
      late LiveConnection conn;
      await runZonedGuarded(() async {
        final ready = Completer<void>();
        final ch = _FailingWsChannel(ready.future);
        final connector = WebRtcLiveConnector(
          connect: (_) => ch,
          initRenderer: (_) async {},
          createPeer: (_) async => _StubPeerConnection(),
        );
        conn = await connector.connect(session);
        ready.completeError(
          WebSocketChannelException('failed wss://example.invalid/ws?token=secret-token'),
        );
        await Future<void>.delayed(Duration.zero);
      }, (e, _) => errors.add(e));

      expect(errors, isEmpty);
      expect(conn.state.value, LiveState.fallback);
    });
  });

  group('Neko input protocol', () {
    test('frames are op, big-endian length, payload', () {
      expect(NekoInput.move(321, 234), [0x01, 0, 4, 0x01, 0x41, 0x00, 0xea]);
      expect(NekoInput.button(1, down: true), [0x05, 0, 4, 0, 0, 0, 1]);
      expect(NekoInput.key(0xff0d, down: false), [0x04, 0, 4, 0, 0, 0xff, 0x0d]);
      expect(NekoInput.scroll(0, -3), [0x02, 0, 5, 0, 0, 0xff, 0xfd, 0]);
    });

    test('keys map to X11 keysyms', () {
      expect(keysymFor(LogicalKeyboardKey.enter), 0xff0d);
      expect(keysymFor(LogicalKeyboardKey.arrowLeft), 0xff51);
      expect(keysymFor(LogicalKeyboardKey.f5), 0xffc2);
      expect(keysymFor(LogicalKeyboardKey.keyA, character: 'a'), 0x61);
      expect(keysymFor(LogicalKeyboardKey.keyA, character: 'é'), 0xe9);
      expect(keysymFor(LogicalKeyboardKey.keyA, character: '€'), 0x010020ac);
    });
  });

  testWidgets('live view: take control, click, type and hand back with a note', (tester) async {
    await setSize(tester, const Size(900, 900));
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.session?.mode, StreamMode.control);
    // No bot run drives the screen: nobody is in control, and no nameless "Bot in control".
    expect(find.text('Watching'), findsOneWidget);
    expect(find.textContaining('Bot in control'), findsNothing);

    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump();
    expect(backend.leaseHeld, isTrue);
    expect(live.connection.controlRequests, 1);
    // In control: the dock holds the tools and Hand Back; the privacy note shows once.
    expect(find.byKey(const Key('handBack')), findsOneWidget);
    expect(find.byKey(const Key('liveCopy')), findsOneWidget);
    expect(find.textContaining('nothing you type or see is sent'), findsOneWidget);

    // A tap in the middle of the surface clicks the middle of the remote screen.
    await tester.tap(find.byKey(const Key('liveSurface')));
    await tester.pump();
    final ops = live.connection.sent.map((f) => f[0]).toList();
    expect(ops, containsAllInOrder([NekoInput.opMove, NekoInput.opButtonDown, NekoInput.opButtonUp]));
    final move = live.connection.sent.firstWhere((f) => f[0] == NekoInput.opMove);
    final x = (move[3] << 8) | move[4];
    final y = (move[5] << 8) | move[6];
    expect((x - 640).abs(), lessThan(4));
    expect((y - 400).abs(), lessThan(4));

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(live.connection.sent.where((f) => f[0] == NekoInput.opKeyDown).isNotEmpty, isTrue);

    await tester.tap(find.byKey(const Key('handBack')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('handBackNote')), 'I signed in');
    await tester.tap(find.byKey(const Key('confirmHandBack')));
    await tester.pump();
    await tester.pump();
    expect(backend.releasedNote, 'I signed in');
    expect(live.connection.releases, 1);
    expect(find.byKey(const Key('takeControl')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('live view: the terminal switch lets the bot keep using shell and files, and renewals keep it', (tester) async {
    await setSize(tester, const Size(900, 900));
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump();
    // Off unless the person turns it on.
    expect(backend.leaseAllowShell, isFalse);

    await tester.tap(find.byKey(const Key('liveShell')));
    await tester.pump();
    await tester.pump();
    expect(backend.leaseAllowShell, isTrue);
    expect(find.textContaining('can keep using its terminal and files'), findsOneWidget);
    final on = tester.widget<IconButton>(find.descendant(of: find.byKey(const Key('liveShell')), matching: find.byType(IconButton)));
    expect(on.isSelected, isTrue);

    await tester.tap(find.byKey(const Key('liveShell')));
    await tester.pump();
    await tester.pump();
    expect(backend.leaseAllowShell, isFalse);
    expect(find.textContaining('fully paused'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('live view falls back to screenshots and shows latency', (tester) async {
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('12 ms'), findsOneWidget);
    live.connection.goFallback();
    await tester.pump();
    expect(find.textContaining('Screenshots'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a takeover request shows in the live view and can be dismissed', (tester) async {
    final backend = FakeBackend()..openTakeovers = [takeoverFor()];
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId, takeoverId: 'tk1')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const Key('takeoverBanner')), findsOneWidget);
    expect(find.textContaining('Please sign in to the site'), findsOneWidget);
    await tester.tap(find.text('Dismiss'));
    await tester.pump();
    await tester.pump();
    expect(backend.dismissed, ['tk1']);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the inbox lists takeover requests first', (tester) async {
    final backend = FakeBackend()..openTakeovers = [takeoverFor()];
    await tester.pumpWidget(harness(backend, const InboxScreen(initialFilter: InboxFilter.needsYou)));
    await tester.pumpAndSettle();
    expect(find.text('Ada needs your help'), findsOneWidget);
    expect(find.byKey(const Key('openTakeover')), findsOneWidget);
    await tester.tap(find.byKey(const Key('dismissTakeover')));
    await tester.pumpAndSettle();
    expect(backend.dismissed, ['tk1']);
  });

  testWidgets('chat shows takeover requests and pause notices from run events', (tester) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('messageInput')), 'sign in to the site');
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    backend.runEventsController
      ..add(ev(1, 'lease.changed', {'computer_id': computerId, 'holder_type': 'user', 'mode': 'control'}))
      ..add(ev(2, 'lease.changed', {'computer_id': computerId, 'holder_type': 'bot', 'mode': 'control'}))
      ..add(ev(3, 'takeover.requested', {'computer_id': computerId, 'reason': 'Please sign in to the site'}));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('a person is in control'), findsOneWidget);
    expect(find.text('The bot is back in control'), findsOneWidget);
    expect(find.byKey(const Key('chatTakeover')), findsOneWidget);
    expect(find.byKey(const Key('chatTakeControl')), findsOneWidget);
    backend.runEventsController.add(ev(4, 'takeover.resolved', {'computer_id': computerId, 'outcome': 'completed', 'note': 'Done'}));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('Handed back'), findsOneWidget);
    expect(find.byKey(const Key('chatTakeControl')), findsNothing);
  });

  testWidgets('computers: create a private desktop computer and switch a profile', (tester) async {
    await setSize(tester, const Size(600, 1000));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ComputersScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Team computer'), findsWidgets);

    await tester.tap(find.byKey(const Key('newComputer')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('computerName')), 'Ada desktop');
    await tester.tap(find.byKey(const Key('computerDesktop')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('createComputer')));
    await tester.pumpAndSettle();
    expect(backend.createdComputers, ['Ada desktop:desktop:$botId']);

    await tester.tap(find.byKey(const Key('computerMenu-$computerId')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Switch to Desktop'));
    await tester.pumpAndSettle();
    expect(backend.computerUpdates, ['desktop']);
    // Asleep, so nothing to stop and no question; it says it worked.
    expect(find.text('Switched to Desktop. Open Live View to watch its screen.'), findsOneWidget);

    // Team computers: how many bots use the desktop at once (D-148).
    await tester.tap(find.byKey(const Key('computerMenu-$computerId')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Desktop users at once'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('desktops-3')));
    await tester.pumpAndSettle();
    expect(backend.computerUpdates, ['desktop', 'desktops:3']);
  });

  testWidgets('computers: switching a running computer asks first, since it restarts', (tester) async {
    await setSize(tester, const Size(600, 1000));
    final backend = FakeBackend()..teamComputerState = ComputerState.running;
    await tester.pumpWidget(harness(backend, const ComputersScreen()));
    await tester.pumpAndSettle();
    Future<void> pick() async {
      await tester.tap(find.byKey(const Key('computerMenu-$computerId')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Switch to Desktop'));
      await tester.pumpAndSettle();
    }

    await pick();
    expect(find.textContaining('The computer restarts to switch'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(backend.computerUpdates, isEmpty);

    await pick();
    await tester.tap(find.text('Switch'));
    await tester.pumpAndSettle();
    expect(backend.computerUpdates, ['desktop']);
    expect(find.text('Switched to Desktop. Open Live View to watch its screen.'), findsOneWidget);
    // Long enough to read, then it goes.
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
    expect(find.textContaining('Switched to Desktop'), findsNothing);
  });

  testWidgets('computers: the open list follows state changes and pulls to refresh', (tester) async {
    await setSize(tester, const Size(600, 1000));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ComputersScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Asleep'), findsOneWidget);

    // It reconnects while the page is open: the next reload shows it, no reopening.
    backend.teamComputerState = ComputerState.running;
    await tester.pump(ComputersScreen.refreshEvery);
    await tester.pumpAndSettle();
    expect(find.text('Running'), findsOneWidget);

    backend.teamComputerState = ComputerState.stopped;
    await tester.fling(find.byKey(const Key('computer-$computerId')), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Stopped'), findsOneWidget);
  });

  testWidgets('side panel: the live view plays inline, opens full screen and comes back', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _AwakeDesktop();
    final live = FakeLiveConnector();
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => const Scaffold(body: SizedBox(width: 420, child: ComputerScreen(embedded: true)))),
      GoRoute(path: '/computer/live', builder: (_, s) => LiveViewScreen(computerId: s.uri.queryParameters['c']!)),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), unlockersProvider.overrideWithValue(FakeUnlockers()), liveConnectorProvider.overrideWithValue(live)],
      child: MaterialApp.router(routerConfig: router, localizationsDelegates: testLocalizationsDelegates, supportedLocales: AppLocalizations.supportedLocales),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // Already running: opens directly into the unified live view inline, with control and expand.
    expect(find.byKey(const Key('openLiveView')), findsNothing);
    expect(find.byKey(const Key('liveSurface')), findsOneWidget);
    expect(find.byKey(const Key('takeControl')), findsOneWidget);
    expect(live.session?.mode, StreamMode.control);

    await tester.tap(find.byKey(const Key('liveExpand')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    // Full screen: one stream (the panel steps aside), and a way back to the panel.
    expect(find.byKey(const Key('liveSurface')), findsOneWidget);
    expect(find.byKey(const Key('liveMinimize')), findsOneWidget);

    await tester.tap(find.byKey(const Key('liveMinimize')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const Key('liveExpand')), findsOneWidget);
  });

  testWidgets('asleep desktop renders the unified live view layout without waking or connecting', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _AsleepDesktop();
    final live = FakeLiveConnector();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        backendProvider.overrideWithValue(backend),
        unlockersProvider.overrideWithValue(FakeUnlockers()),
        liveConnectorProvider.overrideWithValue(live),
      ],
      child: MaterialApp(
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SizedBox(width: 420, child: ComputerScreen(embedded: true))),
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // Unified LiveViewScreen chrome is rendered, but no WebRTC stream is opened while asleep.
    expect(find.byType(LiveViewScreen), findsOneWidget);
    expect(find.byKey(const Key('liveStatus')), findsOneWidget);
    expect(find.byKey(const Key('liveExpand')), findsOneWidget);
    expect(find.byKey(const Key('openLiveView')), findsOneWidget);
    expect(find.byKey(const Key('liveSurface')), findsNothing);
    expect(live.session, isNull);
    expect(live.connects, 0);
    // On light theme, the embedded asleep canvas follows the theme surface rather than solid black.
    final canvasBox = tester.widget<ColoredBox>(
      find.ancestor(of: find.byKey(const Key('openLiveView')), matching: find.byType(ColoredBox)).first,
    );
    final scheme = Theme.of(tester.element(find.byKey(const Key('openLiveView')))).colorScheme;
    expect(canvasBox.color, scheme.surfaceContainerLow);
    final helpText = tester.widget<Text>(find.textContaining('This computer is asleep'));
    expect(helpText.style?.color, scheme.onSurfaceVariant);
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('a desktop computer switches back to browser-only from the same panel, asking first', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _AwakeDesktop();
    await tester.pumpWidget(ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), unlockersProvider.overrideWithValue(FakeUnlockers()), liveConnectorProvider.overrideWithValue(FakeLiveConnector())],
      child: MaterialApp(
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SizedBox(width: 420, child: ComputerScreen(embedded: true))),
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Desktop · uses more memory'), findsOneWidget);

    await tester.tap(find.byKey(const Key('switchToBrowserOnly')));
    await tester.pumpAndSettle();
    expect(find.textContaining('The computer restarts to switch'), findsOneWidget);
    await tester.tap(find.text('Switch'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(backend.computerUpdates, ['headless']);
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('with a bot in control, the dock names that bot and shows its face', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _AwakeDesktop()..leaseBot = botId;
    await tester.pumpWidget(ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), unlockersProvider.overrideWithValue(FakeUnlockers()), liveConnectorProvider.overrideWithValue(FakeLiveConnector())],
      child: MaterialApp(
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: SizedBox(width: 420, child: ComputerScreen(botId: botId, embedded: true))),
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    // The Screen tab names the bot driving it (the customer's build 117 round, check 33).
    expect(find.text('Ada is using this computer'), findsOneWidget);
    expect(find.byType(BotAvatar), findsOneWidget);
    expect(find.byIcon(LucideIcons.bot), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the full-screen live view switches back to browser-only from its menu and closes', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _AwakeDesktop();
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => const Scaffold(body: Text('home'))),
      GoRoute(path: '/computer/live', builder: (_, s) => LiveViewScreen(computerId: s.uri.queryParameters['c']!)),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), unlockersProvider.overrideWithValue(FakeUnlockers()), liveConnectorProvider.overrideWithValue(FakeLiveConnector())],
      child: MaterialApp.router(routerConfig: router, localizationsDelegates: testLocalizationsDelegates, supportedLocales: AppLocalizations.supportedLocales),
    ));
    await tester.pump();
    router.push('/computer/live?c=$computerId');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byKey(const Key('liveMore')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byKey(const Key('liveSwitchToBrowserOnly')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.textContaining('The computer restarts to switch'), findsOneWidget);
    await tester.tap(find.text('Switch'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(backend.computerUpdates, ['headless']);
    expect(find.text('home'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('control taken in the side panel carries over to full screen', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _AwakeDesktop();
    final live = FakeLiveConnector();
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => const Scaffold(body: SizedBox(width: 420, child: ComputerScreen(embedded: true)))),
      GoRoute(path: '/computer/live', builder: (_, s) => LiveViewScreen(computerId: s.uri.queryParameters['c']!)),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), unlockersProvider.overrideWithValue(FakeUnlockers()), liveConnectorProvider.overrideWithValue(live)],
      child: MaterialApp.router(routerConfig: router, localizationsDelegates: testLocalizationsDelegates, supportedLocales: AppLocalizations.supportedLocales),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connection.isHost.value, isTrue);

    // The live server still counts the panel's connection as holding the seat for a moment, so
    // the full-screen view's first request is refused.
    live.connection.refuse = 1;
    await tester.tap(find.byKey(const Key('liveExpand')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const Key('liveMinimize')), findsOneWidget);
    expect(live.connection.releases, greaterThan(0), reason: 'the panel gives up the seat as it expands');
    // It asks again rather than showing "in control" with input that goes nowhere.
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connection.isHost.value, isTrue);
    final keyboard = tester.widget<IconButton>(find.descendant(of: find.byKey(const Key('liveKeyboard')), matching: find.byType(IconButton)));
    expect(keyboard.onPressed, isNotNull);
    await tester.tap(find.byKey(const Key('liveMinimize')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  });
  // Casama Link (D-296): away from a self-hosted server, live video goes through Casama Cloud's
  // relay on plans that have it. Without it the screen still shows, and the tip says why.
  testWidgets('away from a server whose plan has no live video: screenshots, and the reason', (tester) async {
    final request = RequestOptions(path: '/v1/computers/$computerId/stream-session');
    final backend = FakeBackend()
      ..streamSessionError = DioException(
        requestOptions: request,
        response: Response(requestOptions: request, statusCode: 409, data: {'code': 'live_view_needs_plan', 'message': 'no'}),
      );
    await tester.pumpWidget(liveHarness(backend, FakeLiveConnector(), const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.textContaining('Screenshots'), findsOneWidget);
    bool tip(String text) => find.byWidgetPredicate((w) => w is Tooltip && (w.message ?? '').contains(text)).evaluate().isNotEmpty;
    expect(tip('comes with Plus and up'), isTrue);
    expect(tip("can't get through this network"), isFalse);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('live view on a phone: rotate hint upright, controls beside the screen sideways', (tester) async {
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await setSize(tester, const Size(390, 844));
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const Key('liveRotateHint')), findsOneWidget);
    expect(find.byType(AppBar), findsWidgets);

    // Sideways: no header, the tools in the bar beside the screen, nothing over it.
    await setSize(tester, const Size(844, 390));
    await tester.pump();
    expect(find.byKey(const Key('liveRotateHint')), findsNothing);
    expect(find.byType(AppBar), findsNothing);
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump();
    expect(backend.leaseHeld, isTrue);
    for (final k in ['liveKeyboard', 'liveRightClick', 'livePaste', 'liveCopy', 'handBack', 'liveMore', 'liveStatus']) {
      expect(find.byKey(Key(k)), findsOneWidget, reason: k);
    }
    // Save Screenshot waits behind ⋯.
    await tester.tap(find.byKey(const Key('liveMore')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('liveScreenshot')), findsOneWidget);
    expect(find.byKey(const Key('teachStart')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('reopening the live view soon after leaving reuses the same video, with no reconnect', (tester) async {
    LiveConnectionPool.enabledForTest = true;
    addTearDown(() {
      LiveConnectionPool.clear();
      LiveConnectionPool.enabledForTest = null;
    });
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 1);

    // Back to the chat: the connection is parked, not closed.
    await tester.pumpWidget(liveHarness(backend, live, const SizedBox()));
    await tester.pump();
    expect(live.connection.closed, isFalse);

    // Open again from the floating card: the parked one comes back.
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 1, reason: 'no second stream session or WebRTC dial');
    expect(live.connection.closed, isFalse);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('maximizing and minimizing live view hands off the same connection with zero reconnects', (tester) async {
    LiveConnectionPool.enabledForTest = true;
    addTearDown(() {
      LiveConnectionPool.clear();
      LiveConnectionPool.enabledForTest = null;
    });
    await setSize(tester, const Size(1300, 900));
    final backend = _AwakeDesktop();
    final live = FakeLiveConnector();
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => const Scaffold(body: SizedBox(width: 420, child: ComputerScreen(embedded: true)))),
      GoRoute(path: '/computer/live', builder: (_, s) => LiveViewScreen(computerId: s.uri.queryParameters['c']!)),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        backendProvider.overrideWithValue(backend),
        unlockersProvider.overrideWithValue(FakeUnlockers()),
        liveConnectorProvider.overrideWithValue(live),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 1);

    await tester.tap(find.byKey(const Key('liveExpand')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byKey(const Key('liveMinimize')), findsOneWidget);
    expect(live.connects, 1, reason: 'expanding reuses the live connection without reconnecting');

    await tester.tap(find.byKey(const Key('liveMinimize')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byKey(const Key('liveExpand')), findsOneWidget);
    expect(live.connects, 1, reason: 'minimizing back reuses the same connection too');
  });

  testWidgets('browser toolbar buttons and Go to URL send server-backed browser actions', (tester) async {
    await setSize(tester, const Size(900, 900));
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.byKey(const Key('vmBrowserBack')));
    await tester.tap(find.byKey(const Key('vmBrowserForward')));
    await tester.tap(find.byKey(const Key('vmBrowserReload')));
    await tester.tap(find.byKey(const Key('vmBrowserStop')));
    await tester.pump();

    await tester.tap(find.byKey(const Key('vmBrowserGoToUrl')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'example.com');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pumpAndSettle();

    expect(live.connection.browserActions, [
      (action: 'back', url: null),
      (action: 'forward', url: null),
      (action: 'reload', url: null),
      (action: 'stop', url: null),
      (action: 'open', url: 'https://example.com'),
    ]);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('live cost pill ticks estimated USD and shows BYO when workspace-billed', (tester) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend()
      ..streamMeter = StreamMeter(
        runningSince: DateTime.now().toUtc().subtract(const Duration(minutes: 2)),
        usdPerHour: 0.18,
        todayUsd: 0.001,
        byo: false,
        provider: 'instabox',
      );
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const Key('liveCostPill')), findsOneWidget);
    // 2 min at $0.18/hr = $0.0060 + $0.0010 today = $0.0070
    expect(find.textContaining('\$0.007'), findsOneWidget);
    expect(find.textContaining('2m '), findsOneWidget);

    // BYO provider displays BYO + elapsed time.
    final byoBackend = FakeBackend()
      ..streamMeter = StreamMeter(
        runningSince: DateTime.now().toUtc().subtract(const Duration(seconds: 45)),
        usdPerHour: 0,
        todayUsd: 0,
        byo: true,
        provider: 'instabox',
      );
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    await tester.pumpWidget(liveHarness(byoBackend, FakeLiveConnector(), const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.textContaining('BYO · '), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the phone keyboard leaves the screen where it is and puts a key bar above itself', (tester) async {
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await setSize(tester, const Size(390, 844));
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump();

    final surface = find.byKey(const Key('liveSurface'));
    final before = surface.evaluate().isEmpty ? null : tester.getRect(surface.first);
    expect(find.byKey(const Key('liveKeyboardBar')), findsNothing);

    await tester.tap(find.byKey(const Key('liveKeyboard')));
    tester.view.viewInsets = FakeViewPadding(bottom: 300 * tester.view.devicePixelRatio);
    addTearDown(tester.view.resetViewInsets);
    await tester.pump();
    await tester.pump();

    final bar = find.byKey(const Key('liveKeyboardBar'));
    expect(bar, findsOneWidget);
    expect(tester.getRect(bar).bottom, closeTo(844 - 300, 0.5), reason: 'the bar sits right on the keyboard');
    if (before != null) expect(tester.getRect(surface.first), before, reason: 'the screen does not move or shrink');
    expect(tester.widget<Scaffold>(find.byType(Scaffold).first).resizeToAvoidBottomInset, isFalse);

    // Esc reaches the computer.
    final sentBefore = live.connection.sent.length;
    await tester.tap(find.byKey(const Key('liveKeyEsc')));
    await tester.pump();
    expect(live.connection.sent.length, sentBefore + 2, reason: 'key down and key up');

    // Hide closes it again.
    await tester.tap(find.byKey(const Key('liveKeyHide')));
    tester.view.resetViewInsets();
    await tester.pump();
    expect(find.byKey(const Key('liveKeyboardBar')), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  // D-218: the app offers only what a personal computer can do.
  testWidgets('a personal computer shows screenshots, not live view, terminal, checkpoints or sleep', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _PersonalComputer();
    Future<void> show(ComputerState state) async {
      await tester.pumpWidget(liveHarness(
        backend,
        FakeLiveConnector(),
        Scaffold(body: SizedBox(width: 420, child: ComputerPanel(key: ValueKey(state), computer: _personal(state), embedded: true))),
      ));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
    }

    await show(ComputerState.running);
    expect(find.text('Connected'), findsOneWidget);
    expect(find.textContaining('a new screenshot every few seconds'), findsOneWidget);
    expect(find.text('Files'), findsOneWidget);
    for (final gone in ['openLiveView', 'liveSurface', 'computerSleep', 'computerStart', 'switchToDesktop']) {
      expect(find.byKey(Key(gone)), findsNothing, reason: gone);
    }
    expect(find.text('Terminal'), findsNothing);
    expect(find.text('Checkpoints'), findsNothing);
    expect(find.byIcon(LucideIcons.slidersHorizontal), findsNothing);

    await show(ComputerState.stopped);
    expect(find.text('Offline'), findsOneWidget);
    expect(find.byKey(const Key('personalOffline')), findsOneWidget);
    expect(find.text('Files'), findsNothing);
    expect(find.byKey(const Key('computerStart')), findsNothing);
    await tester.pump(const Duration(seconds: 11));
  });

  // D-447: used-up computer hours explain themselves on a cloud computer, and never on your own.
  testWidgets("a cloud computer says when the month's computer hours are used; a personal one never does", (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = _HoursUsed();
    Future<void> show(Computer computer) async {
      await tester.pumpWidget(liveHarness(
        backend,
        FakeLiveConnector(),
        Scaffold(body: SizedBox(width: 420, child: ComputerPanel(key: ValueKey(computer.kind), computer: computer, embedded: true))),
      ));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
    }

    await show(_personal(ComputerState.stopped).copyWith(kind: ComputerKindEnum.team, provider: 'docker', state: ComputerState.sleeping));
    expect(find.byKey(const Key('computerHoursCard')), findsOneWidget);
    expect(find.textContaining('Chat still works'), findsOneWidget);
    expect(find.byKey(const Key('computerHoursUpgrade')), findsOneWidget);

    await show(_personal(ComputerState.stopped));
    expect(find.byKey(const Key('computerHoursCard')), findsNothing);
    expect(find.textContaining("never uses your plan's computer hours"), findsOneWidget);
    await tester.pump(const Duration(seconds: 11));
  });

  testWidgets('the computers list offers no live view or desktop switch on a personal computer', (tester) async {
    await setSize(tester, const Size(600, 1000));
    await tester.pumpWidget(harness(_PersonalComputer(), const ComputersScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Connected'), findsOneWidget);
    expect(find.text('local'), findsNothing);
    await tester.tap(find.byKey(const Key('computerMenu-$computerId')));
    await tester.pumpAndSettle();
    expect(find.text('Live view'), findsNothing);
    expect(find.text('Switch to Headless'), findsNothing);
    expect(find.text('Rename'), findsOneWidget);
  });

  testWidgets('live view quick actions: paste and copy go through the clipboard; Enter on the phone keyboard sends Return', (tester) async {
    await setSize(tester, const Size(900, 900));
    String? deviceClipboard = 'from my phone';
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') deviceClipboard = (call.arguments as Map)['text'] as String?;
      if (call.method == 'Clipboard.getData') return {'text': deviceClipboard};
      return null;
    });
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byKey(const Key('livePaste')));
    await tester.pump(const Duration(milliseconds: 200));
    expect(live.connection.clipboardSet, ['from my phone']);
    // Ctrl+V: Control down, v down, v up, Control up.
    final keys = live.connection.sent.where((f) => f[0] == NekoInput.opKeyDown).map((f) => (f[5] << 8) | f[6]).toList();
    expect(keys, containsAllInOrder([0xffe3, 0x76]));

    await tester.tap(find.byKey(const Key('liveCopy')));
    await tester.pump(const Duration(milliseconds: 50));
    live.connection.remote.value = 'copied on the computer';
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump();
    expect(deviceClipboard, 'copied on the computer');

    // The phone keyboard: Enter types Return, and Backspace still works on an "empty" field.
    live.connection.sent.clear();
    final field = tester.widget<TextField>(find.byKey(const Key('liveTyping')));
    field.onChanged!('\u200bhi\n');
    field.onChanged!('');
    final downs = live.connection.sent.where((f) => f[0] == NekoInput.opKeyDown).map((f) => (f[5] << 8) | f[6]).toList();
    expect(downs, [0x68, 0x69, 0xff0d, 0xff08]);
  });

  testWidgets('live view: two-finger pinch-zoom does not drag or click on the remote screen', (tester) async {
    await setSize(tester, const Size(900, 900));
    final backend = FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(liveHarness(backend, live, const LiveViewScreen(computerId: computerId)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('takeControl')));
    await tester.pump();
    await tester.pump();

    final rect = tester.getRect(find.byKey(const Key('liveSurface')));
    live.connection.sent.clear();

    // Two fingers down, pinch apart, lift both: must never send mouse down/up to the VM.
    final f1 = await tester.startGesture(rect.center - const Offset(20, 0), kind: PointerDeviceKind.touch);
    final f2 = await tester.startGesture(rect.center + const Offset(20, 0), kind: PointerDeviceKind.touch);
    await tester.pump(const Duration(milliseconds: 20));
    await f1.moveBy(const Offset(-40, 0));
    await f2.moveBy(const Offset(40, 0));
    await tester.pump(const Duration(milliseconds: 120));
    await f1.up();
    await f2.up();
    await tester.pump();

    final pinchButtons = live.connection.sent.where((f) => f[0] == NekoInput.opButtonDown || f[0] == NekoInput.opButtonUp);
    expect(pinchButtons, isEmpty);

    // A quick single-finger tap afterwards still clicks cleanly.
    final tap = await tester.startGesture(rect.center, kind: PointerDeviceKind.touch);
    await tester.pump(const Duration(milliseconds: 20));
    await tap.up();
    await tester.pump();

    final tapOps = live.connection.sent.map((f) => f[0]).toList();
    expect(tapOps, containsAllInOrder([NekoInput.opButtonDown, NekoInput.opButtonUp]));
  });
}

Computer _personal(ComputerState state) => Computer(
      id: computerId,
      orgId: orgId,
      kind: ComputerKindEnum.local,
      name: 'Work laptop',
      ownerBotId: null,
      lastActiveAt: null,
      error: null,
      provider: 'local',
      profile: ComputerProfileEnum.desktop,
      state: state,
      size: ComputerSize(cpus: 1),
      hasSnapshot: false,
      maxDesktops: 1,
      createdAt: DateTime(2026),
    );

class _PersonalComputer extends FakeBackend {
  ComputerState state = ComputerState.running;
  @override
  Future<List<Computer>> computers(String orgId) async => [_personal(state)];
}

class _HoursUsed extends FakeBackend {
  _HoursUsed() {
    billingEnabled = true;
  }
  @override
  Future<BillingSummary> billing(String orgId) async => (await super.billing(orgId)).copyWith(
    computerHours: BillingSummaryComputerHours(usedHours: 5, limitHours: 5, resetsAt: DateTime.utc(2026, 12, 1)),
  );
}

class _AwakeDesktop extends FakeBackend {
  @override
  Future<List<Computer>> computers(String orgId) async => [
    for (final c in await super.computers(orgId)) c.copyWith(profile: ComputerProfileEnum.desktop, state: ComputerState.running),
  ];
}

class _AsleepDesktop extends FakeBackend {
  @override
  Future<List<Computer>> computers(String orgId) async => [
    for (final c in await super.computers(orgId)) c.copyWith(profile: ComputerProfileEnum.desktop, state: ComputerState.sleeping),
  ];
}

class _FailingWsSink implements WebSocketSink {
  @override
  Future<void> close([int? closeCode, String? closeReason]) =>
      Future<void>.error(StateError('socket closed'));
  @override
  void add(dynamic data) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FailingWsChannel implements WebSocketChannel {
  _FailingWsChannel(this._ready);
  final Future<void> _ready;
  final _stream = StreamController<dynamic>.broadcast();
  @override
  final WebSocketSink sink = _FailingWsSink();
  @override
  Stream<dynamic> get stream => _stream.stream;
  @override
  Future<void> get ready => _ready;
  @override
  int? get closeCode => null;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubPeerConnection implements RTCPeerConnection {
  @override
  Future<void> close() async {}
  @override
  Future<void> dispose() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
