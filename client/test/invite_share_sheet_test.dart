import 'dart:ui' as ui;

import 'package:casama/core/analytics.dart';
import 'package:casama/core/share.dart';
import 'package:casama/features/referrals/invite_ask.dart';
import 'package:casama/features/referrals/invite_contacts.dart';
import 'package:casama/features/referrals/invite_qr.dart';
import 'package:casama/features/referrals/invite_share_sheet.dart';
import 'package:casama/features/referrals/invite_story.dart';
import 'package:casama/features/referrals/made_with_casama.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import 'app_test.dart' show setSize;

/// The invite sheet (docs/SHARE-GROWTH-PLAN.md §2.3): its ways to send, what each logs, the story
/// picture, the QR screen and From Contacts.

Referral _referral({ReferralInvites? invites, num welcome = 2}) => Referral(
  enabled: true,
  code: 'K7M2QX',
  link: 'https://casama.ai/i/K7M2QX',
  rewardUsd: 2,
  welcomeUsd: welcome,
  rewardCap: 20,
  invited: 0,
  rewarded: 0,
  pending: 0,
  earnedUsd: 0,
  invitedBy: null,
  redeemUntil: null,
  invites: invites,
);

/// PNG width and height, from its header.
(int, int) _pngSize(Uint8List png) {
  final b = ByteData.sublistView(png);
  return (b.getUint32(16), b.getUint32(20));
}

void main() {
  final events = <(String, Map<String, Object>?)>[];
  final launched = <Uri>[];
  final shared = <ShareParams>[];

  setUp(() {
    events.clear();
    launched.clear();
    shared.clear();
    Analytics.onCaptureForTest = (e, p) => events.add((e, p));
    inviteLaunch = (uri) async {
      launched.add(uri);
      return true;
    };
    sharePlatform = (p) async {
      shared.add(p);
      return const ShareResult('com.whatsapp', ShareResultStatus.success);
    };
  });

  tearDown(() => Analytics.onCaptureForTest = null);

  List<Map<String, Object>?> logged(String name) => [
    for (final (e, p) in events)
      if (e == name) p,
  ];

  Future<BuildContext> open(
    WidgetTester tester, {
    Size size = const Size(420, 1000),
  }) async {
    await setSize(tester, size);
    late BuildContext captured;
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (c) {
                captured = c;
                return const SizedBox.expand();
              },
            ),
          ),
        ),
      ),
    );
    return captured;
  }

  testWidgets('the sheet shows the card, the apps and every way to send', (
    tester,
  ) async {
    final context = await open(tester);
    showInviteShareSheet(
      context,
      _referral(),
      InvitePlace.settings,
      name: 'Maya',
    );
    await tester.pumpAndSettle();
    expect(find.text('Send Your Invite'), findsOneWidget);
    expect(find.text('For Maya. Pick how to send it.'), findsOneWidget);
    expect(find.text("Maya, you're invited to Casama"), findsOneWidget);
    expect(
      find.text('Plus \$2 of free usage after the first chat'),
      findsOneWidget,
    );
    expect(find.text('casama.ai/i/K7M2QX?to=Maya'), findsOneWidget);
    // flutter_test runs as Android: every app, Messages included.
    for (final key in [
      'inviteSend-whatsapp',
      'inviteSend-telegram',
      'inviteSend-sms',
      'inviteSend-email',
      'inviteSendMore',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget, reason: key);
    }
    for (final key in [
      'inviteStory',
      'inviteQr',
      'inviteContacts',
      'inviteCopyLink',
      'inviteWatchFilm',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget, reason: key);
    }
    expect(logged('invite_sheet_opened'), [
      {'place': 'settings'},
    ]);
  });

  testWidgets(
    'WhatsApp opens with the message and logs the way and the result',
    (tester) async {
      final context = await open(tester);
      showInviteShareSheet(
        context,
        _referral(
          invites: ReferralInvites(total: 3, used: 0, left: 3, unlocked: true),
        ),
        InvitePlace.ask,
        name: 'Maya',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('inviteSend-whatsapp')));
      await tester.pumpAndSettle();
      expect(launched.single.host, 'wa.me');
      expect(
        launched.single.queryParameters['text'],
        contains('https://casama.ai/i/K7M2QX?to=Maya'),
      );
      expect(logged('referral_shared').single, {
        'method': 'whatsapp',
        'place': 'ask',
        'named': true,
      });
      expect(logged('share_result').single, {
        'kind': 'invite_link',
        'place': 'ask',
        'status': 'success',
        'target': 'whatsapp',
      });

      // Closing after a send says so.
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
      expect(logged('invite_sheet_closed'), [
        {'place': 'ask', 'outcome': 'sent'},
      ]);
    },
  );

  testWidgets(
    'More goes through the tracked system sheet; closing with nothing sent says closed',
    (tester) async {
      final context = await open(tester);
      showInviteShareSheet(context, _referral(), InvitePlace.settings);
      await tester.pumpAndSettle();
      expect(find.text("You're invited to Casama"), findsOneWidget);
      await tester.tap(find.byKey(const Key('inviteSendMore')));
      await tester.pumpAndSettle();
      expect(shared.single.text, contains('https://casama.ai/i/K7M2QX'));
      expect(logged('referral_shared').single, {
        'method': 'share',
        'place': 'settings',
        'named': false,
      });
      expect(logged('share_result').single, {
        'kind': 'invite_link',
        'place': 'settings',
        'status': 'success',
        'target': 'whatsapp',
      });

      final context2 = await open(tester);
      events.clear();
      showInviteShareSheet(context2, _referral(), InvitePlace.settings);
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
      expect(logged('invite_sheet_closed'), [
        {'place': 'settings', 'outcome': 'closed'},
      ]);
    },
  );

  testWidgets('an app that won\'t open says so and logs a failed send', (
    tester,
  ) async {
    inviteLaunch = (_) async => false;
    final context = await open(tester);
    showInviteShareSheet(context, _referral(), InvitePlace.settings);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('inviteSend-telegram')));
    await tester.pumpAndSettle();
    expect(
      find.text("Couldn't open that app. Pick it from More instead."),
      findsOneWidget,
    );
    expect(logged('share_result').single, {
      'kind': 'invite_link',
      'place': 'settings',
      'status': 'failed',
      'target': 'telegram',
    });
  });

  testWidgets('Copy Link copies the named link', (tester) async {
    final context = await open(tester);
    showInviteShareSheet(
      context,
      _referral(),
      InvitePlace.settings,
      name: 'Maya',
    );
    await tester.pumpAndSettle();
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.ensureVisible(find.byKey(const Key('inviteCopyLink')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('inviteCopyLink')));
    await tester.pumpAndSettle();
    expect(copied, ['https://casama.ai/i/K7M2QX?to=Maya']);
    expect(logged('referral_shared').single, {
      'method': 'copy',
      'place': 'settings',
      'named': true,
    });
    expect(logged('share_result').single?['target'], 'copy');
  });

  testWidgets('Show QR Code: the link as a big code, with the code under it', (
    tester,
  ) async {
    final context = await open(tester, size: const Size(390, 844));
    showInviteShareSheet(context, _referral(), InvitePlace.settings);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('inviteQr')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inviteQrScreen')), findsOneWidget);
    expect(find.byKey(const Key('inviteQrCode')), findsOneWidget);
    expect(find.text('Code K7M2QX'), findsOneWidget);
    expect(logged('referral_shared').single, {
      'method': 'qr',
      'place': 'settings',
      'named': false,
    });
    await tester.tap(find.byKey(const Key('inviteQrClose')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inviteQrScreen')), findsNothing);
  });

  testWidgets(
    'From Contacts: the picked friend\'s first name goes on the link, nothing else is logged',
    (tester) async {
      pickInviteContact = () async => (
        const InviteContact(
          firstName: 'Maya',
          phones: ['+1 415 555 0100'],
          emails: ['maya@example.com'],
        ),
        null,
      );
      addTearDown(
        () =>
            pickInviteContact = () async =>
                (null, InviteContactFailure.unsupported),
      );
      final context = await open(tester);
      showInviteShareSheet(context, _referral(), InvitePlace.settings);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('inviteContacts')));
      await tester.pumpAndSettle();
      expect(find.text('Send to Maya'), findsOneWidget);
      expect(find.byKey(const Key('inviteContactSms-0')), findsOneWidget);
      expect(find.byKey(const Key('inviteContactEmail-0')), findsOneWidget);
      await tester.tap(find.byKey(const Key('inviteContactWhatsApp-0')));
      await tester.pumpAndSettle();
      expect(
        launched.single.toString(),
        startsWith('https://wa.me/14155550100?text='),
      );
      expect(launched.single.queryParameters['text'], contains('?to=Maya'));
      expect(logged('invite_contacts_result'), [
        {'status': 'picked'},
      ]);
      expect(logged('referral_shared').single, {
        'method': 'contacts',
        'place': 'settings',
        'named': true,
      });
      // No number, address or name in any event.
      for (final (_, p) in events) {
        final values = (p?.values ?? const []).join(' ');
        expect(values, isNot(contains('415')));
        expect(values, isNot(contains('maya@')));
        expect(values, isNot(contains('Maya')));
      }
    },
  );

  testWidgets('From Contacts: refused or empty contacts say so', (
    tester,
  ) async {
    addTearDown(
      () =>
          pickInviteContact = () async =>
              (null, InviteContactFailure.unsupported),
    );
    final context = await open(tester);
    pickInviteContact = () async => (null, InviteContactFailure.denied);
    showInviteShareSheet(context, _referral(), InvitePlace.settings);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('inviteContacts')));
    await tester.pumpAndSettle();
    expect(
      find.text(
        "Casama can't see your contacts. You can allow it in Settings.",
      ),
      findsOneWidget,
    );
    pickInviteContact = () async =>
        (const InviteContact(firstName: 'Kim'), null);
    await tester.tap(find.byKey(const Key('inviteContacts')));
    await tester.pumpAndSettle();
    expect(logged('invite_contacts_result'), [
      {'status': 'denied'},
      {'status': 'no_number'},
    ]);
  });

  testWidgets('the story picture is 1080×1920 and shares as a PNG', (
    tester,
  ) async {
    final png = await tester.runAsync(() async {
      final art = await loadInviteStoryArt(1);
      expect(art, isNotNull, reason: 'the story art is bundled');
      return renderInviteStory(
        art: art,
        headline: 'Maya, I saved you a Casama invite',
        link: 'https://casama.ai/i/K7M2QX?to=Maya',
        code: 'K7M2QX',
        scan: 'Scan to join',
      );
    });
    expect(png!.sublist(0, 4), [0x89, 0x50, 0x4E, 0x47]);
    expect(_pngSize(png), (1080, 1920));
    // Without the art, a gradient stands in.
    final plain = await tester.runAsync(
      () => renderInviteStory(
        headline: 'I saved you a Casama invite',
        link: 'https://casama.ai/i/K7M2QX',
        code: 'K7M2QX',
        scan: 'Scan to join',
      ),
    );
    expect(_pngSize(plain!), (1080, 1920));
  });

  testWidgets('Share to Story shares the picture through the tracked sheet', (
    tester,
  ) async {
    final context = await open(tester, size: const Size(390, 900));
    showInviteStorySheet(
      context,
      link: 'https://casama.ai/i/K7M2QX',
      code: 'K7M2QX',
      name: null,
      place: InvitePlace.settings,
    );
    // Drawing runs in real async (below); the spinners never settle in fake time.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Swipe to pick a picture'), findsOneWidget);
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const Key('inviteStoryShare')));
      for (var i = 0; i < 50 && shared.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        await tester.pump();
      }
    });
    // The other backgrounds may still be drawing (real async), so no settle here.
    await tester.pump(const Duration(milliseconds: 400));
    expect(shared.single.files!.single.mimeType, 'image/png');
    expect(logged('referral_shared').single, {
      'method': 'story',
      'place': 'settings',
      'named': false,
    });
    expect(logged('share_result').single, {
      'kind': 'invite_story',
      'place': 'settings',
      'status': 'success',
      'target': 'whatsapp',
    });
  });

  testWidgets(
    'the QR picture is a square code with room for the code under it',
    (tester) async {
      final png = await tester.runAsync(
        () =>
            renderInviteQr(link: 'https://casama.ai/i/K7M2QX', code: 'K7M2QX'),
      );
      expect(_pngSize(png!), (1080, 1260));
    },
  );

  testWidgets('Made with Casama adds a slim strip under the card picture', (
    tester,
  ) async {
    final png = await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawRect(
        const Rect.fromLTWH(0, 0, 900, 600),
        Paint()..color = const Color(0xFF336699),
      );
      final card = await recorder.endRecording().toImage(900, 600);
      return withMadeWithCasama(
        card,
        label: 'Made with Casama',
        link: 'casama.ai/i/K7M2QX',
      );
    });
    expect(_pngSize(png!), (900, 600 + 6 * 3 + 34 * 3));
  });
}
