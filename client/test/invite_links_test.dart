import 'package:casama/core/partner_code.dart';
import 'package:casama/core/share.dart';
import 'package:casama/features/referrals/invite_ask.dart';
import 'package:casama/features/referrals/invite_contacts.dart';
import 'package:casama/features/referrals/invite_links.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Invite links, quick-send addresses, contact names and the Play referrer
/// (docs/SHARE-GROWTH-PLAN.md §2.2, §2.3, §2.9).
void main() {
  group('share targets', () {
    test('platform answers land in the catalog buckets, never raw', () {
      expect(shareTarget('com.whatsapp'), 'whatsapp');
      expect(shareTarget('net.whatsapp.WhatsApp.ShareExtension'), 'whatsapp');
      expect(shareTarget('org.telegram.messenger'), 'telegram');
      expect(shareTarget('com.instagram.android'), 'instagram');
      expect(shareTarget('com.facebook.orca'), 'messenger');
      expect(shareTarget('com.apple.UIKit.activity.Message'), 'messages');
      expect(shareTarget('com.google.android.apps.messaging'), 'messages');
      expect(shareTarget('com.apple.UIKit.activity.Mail'), 'mail');
      expect(shareTarget('com.google.android.gm'), 'mail');
      expect(shareTarget('com.google.android.gms'), 'nearby');
      expect(shareTarget('com.apple.UIKit.activity.CopyToPasteboard'), 'copy');
      expect(shareTarget('com.apple.UIKit.activity.SaveToCameraRoll'), 'save');
      expect(shareTarget('com.apple.UIKit.activity.AirDrop'), 'airdrop');
      expect(shareTarget(''), 'unknown');
      expect(shareTarget('unknown'), 'unknown');
      expect(shareTarget('com.example.someapp'), 'other');
      // Quick-send buttons log these targets.
      expect(shareTarget('sms'), 'messages');
      expect(shareTarget('email'), 'mail');
    });
  });

  group('invite links', () {
    test('the language goes on the link next to the name, except English', () {
      expect(inviteLanguage(const Locale('en')), isNull);
      expect(inviteLanguage(const Locale('de')), 'de');
      expect(inviteLanguage(const Locale('pt')), 'pt-BR');
      expect(inviteLanguage(const Locale('pt', 'BR')), 'pt-BR');
      expect(inviteLanguage(const Locale('zh')), 'zh-Hans');
      expect(
        inviteLanguage(
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
        ),
        'zh-Hant',
      );
      expect(inviteLanguage(const Locale('zh', 'TW')), 'zh-Hant');
      expect(inviteLanguage(const Locale('ja')), 'ja');

      const link = 'https://casama.ai/i/K7M2QX';
      expect(invitedLink(link, null), link);
      expect(invitedLink(link, 'Maya'), '$link?to=Maya');
      expect(invitedLink(link, null, lang: 'de'), '$link?l=de');
      expect(
        invitedLink(link, 'José', lang: 'pt-BR'),
        '$link?to=Jos%C3%A9&l=pt-BR',
      );
      expect(invitedLink(link, '<b>', lang: 'ja'), '$link?l=ja');
    });

    testWidgets('the app language picks the link language', (tester) async {
      late BuildContext captured;
      await tester.pumpWidget(
        Localizations(
          locale: const Locale('de'),
          delegates: const [DefaultWidgetsLocalizations.delegate],
          child: Builder(
            builder: (c) {
              captured = c;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(
        invitedLinkFor(captured, 'https://casama.ai/i/K7M2QX', 'Maya'),
        'https://casama.ai/i/K7M2QX?to=Maya&l=de',
      );
    });
  });

  group('quick send', () {
    const text =
        'Maya, I saved you my Casama invite: https://casama.ai/i/K7M2QX?to=Maya';
    const link = 'https://casama.ai/i/K7M2QX?to=Maya';

    test('each app gets the address it reads', () {
      expect(
        quickSendUri(QuickSend.whatsapp, text: text, link: link).toString(),
        'https://wa.me/?text=${Uri.encodeComponent(text)}',
      );
      expect(
        quickSendUri(
          QuickSend.whatsapp,
          text: text,
          link: link,
          phone: '+1 (415) 555-0100',
        ).toString(),
        'https://wa.me/14155550100?text=${Uri.encodeComponent(text)}',
      );
      final tg = quickSendUri(QuickSend.telegram, text: text, link: link);
      expect(tg.host, 't.me');
      expect(tg.path, '/share/url');
      expect(tg.queryParameters['url'], link);
      expect(tg.queryParameters['text'], 'Maya, I saved you my Casama invite');
      expect(
        quickSendUri(
          QuickSend.sms,
          text: 'hi there',
          link: link,
          platform: TargetPlatform.iOS,
        ).toString(),
        'sms:&body=hi%20there',
      );
      expect(
        quickSendUri(
          QuickSend.sms,
          text: 'hi there',
          link: link,
          platform: TargetPlatform.android,
        ).toString(),
        'sms:?body=hi%20there',
      );
      expect(
        quickSendUri(
          QuickSend.sms,
          text: 'hi',
          link: link,
          phone: '+44 20 7946 0958',
          platform: TargetPlatform.android,
        ).toString(),
        'sms:+442079460958?body=hi',
      );
      expect(
        quickSendUri(
          QuickSend.email,
          text: 'hi there',
          link: link,
          subject: 'Your invite',
        ).toString(),
        'mailto:?subject=Your%20invite&body=hi%20there',
      );
      expect(
        quickSendUri(
          QuickSend.email,
          text: 'hi',
          link: link,
          email: 'maya@example.com',
        ).toString(),
        'mailto:maya@example.com?body=hi',
      );
    });

    test('Messages only where it opens', () {
      expect(
        quickSendTargets(platform: TargetPlatform.iOS, web: false),
        QuickSend.values,
      );
      expect(
        quickSendTargets(platform: TargetPlatform.android, web: false),
        QuickSend.values,
      );
      expect(
        quickSendTargets(platform: TargetPlatform.macOS, web: false),
        QuickSend.values,
      );
      expect(
        quickSendTargets(platform: TargetPlatform.windows, web: false),
        isNot(contains(QuickSend.sms)),
      );
      expect(
        quickSendTargets(platform: TargetPlatform.linux, web: false),
        isNot(contains(QuickSend.sms)),
      );
      expect(
        quickSendTargets(platform: TargetPlatform.macOS, web: true),
        isNot(contains(QuickSend.sms)),
      );
      expect(
        quickSendTargets(platform: TargetPlatform.iOS, web: true),
        contains(QuickSend.sms),
      );
    });

    test('WhatsApp numbers: digits with the country code', () {
      expect(whatsappNumber('+63 917 123 4567'), '639171234567');
      expect(whatsappNumber('0044 20 7946 0958'), '442079460958');
      expect(whatsappNumber('123'), isNull);
      expect(whatsappNumber(null), isNull);
    });
  });

  group('contacts', () {
    test('only a clean first name goes on the link', () {
      expect(contactFirstName(first: 'Maya', display: 'Maya Lopez'), 'Maya');
      expect(contactFirstName(first: 'Anne Marie'), 'Anne');
      expect(contactFirstName(display: 'José García'), 'José');
      expect(contactFirstName(display: '(Maya)'), 'Maya');
      expect(contactFirstName(first: 'Maya,'), 'Maya');
      expect(contactFirstName(first: "D'Angelo"), "D'Angelo");
      expect(contactFirstName(first: 'A' * 40), 'A' * 24);
      expect(contactFirstName(first: '', display: 'Kim'), 'Kim');
      expect(contactFirstName(first: '+1 415 555 0100'), isNull);
      expect(contactFirstName(first: '🎉', display: '12345'), isNull);
      expect(contactFirstName(), isNull);
      // What it returns is always a name the invite page greets.
      expect(
        invitedName(
          contactFirstName(first: 'Wolfeschlegelsteinhausenbergerdorff'),
        ),
        isNotNull,
      );
    });

    test('offered on phones only', () {
      expect(
        inviteContactsSupported(platform: TargetPlatform.iOS, web: false),
        isTrue,
      );
      expect(
        inviteContactsSupported(platform: TargetPlatform.android, web: false),
        isTrue,
      );
      expect(
        inviteContactsSupported(platform: TargetPlatform.android, web: true),
        isFalse,
      );
      expect(
        inviteContactsSupported(platform: TargetPlatform.macOS, web: false),
        isFalse,
      );
      expect(
        inviteContactsSupported(platform: TargetPlatform.windows, web: false),
        isFalse,
      );
      expect(
        inviteContactsSupported(platform: TargetPlatform.linux, web: false),
        isFalse,
      );
    });
  });

  group('Google Play install referrer', () {
    test('the invite page\'s Play button carries the code', () {
      expect(
        inviteCodeFromReferrer('utm_source=invite&invite=k7m2qx'),
        'K7M2QX',
      );
      expect(
        inviteCodeFromReferrer('utm_source%3Dinvite%26invite%3DK7M2QX'),
        'K7M2QX',
      );
      expect(inviteCodeFromReferrer('utm_source=site&partner=MAYA'), isNull);
      expect(inviteCodeFromReferrer('invite=<script>'), isNull);
      expect(inviteCodeFromReferrer(''), isNull);
      expect(inviteCodeFromReferrer(null), isNull);
      // A creator code and a friend's code are read apart.
      expect(
        partnerCodeFromReferrer('utm_source=invite&invite=K7M2QX'),
        isNull,
      );
    });

    test(
      'it waits as the pending friend code, unless a link got there first',
      () async {
        SharedPreferences.setMockInitialValues({});
        final p = await SharedPreferences.getInstance();
        final before = PendingInviteCode.changes.value;
        expect(
          await PendingInviteCode.saveFromReferrer(
            'utm_source=invite&invite=K7M2QX',
            prefs: p,
          ),
          isTrue,
        );
        expect(p.getString(PendingInviteCode.key), 'K7M2QX');
        expect(PendingInviteCode.changes.value, before + 1);
        expect(
          await PendingInviteCode.saveFromReferrer(
            'utm_source=invite&invite=OTHER1',
            prefs: p,
          ),
          isFalse,
        );
        expect(p.getString(PendingInviteCode.key), 'K7M2QX');
        expect(
          await PendingInviteCode.saveFromReferrer(
            'utm_source=google-play',
            prefs: p,
          ),
          isFalse,
        );
      },
    );
  });
}
