import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Invite links and quick-send addresses (docs/SHARE-GROWTH-PLAN.md §2.3). Pure functions, so
/// they're tested without a device.

/// The website's language for an invite link (`?l=`), from the app's [locale]: null for English
/// (the page's own language), `pt-BR` for Portuguese, `zh-Hans` / `zh-Hant` for Chinese, otherwise
/// the language code. The page and its preview card are translated with it.
String? inviteLanguage(Locale locale) {
  final lang = locale.languageCode.toLowerCase();
  if (lang == 'en' || !RegExp(r'^[a-z]{2,3}$').hasMatch(lang)) return null;
  if (lang == 'pt') return 'pt-BR';
  if (lang == 'zh') {
    final traditional =
        locale.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
    return traditional ? 'zh-Hant' : 'zh-Hans';
  }
  return lang;
}

/// A first name from a picked contact, for the invite page's greeting: the first word of the
/// given name (or of the display name), at most 24 letters, and only when the website would greet
/// it. Null otherwise. Nothing else about the contact is used.
String? contactFirstName({String? first, String? display}) {
  for (final raw in [first, display]) {
    final word = (raw ?? '').trim().split(RegExp(r'\s+')).first;
    // Brackets, quotes and other marks around a name ("(Maya)", "Maya,") aren't part of it.
    final cleaned = word.replaceAll(
      RegExp(r"^[^\p{L}]+|[^\p{L}\p{M}'’-]+$", unicode: true),
      '',
    );
    if (cleaned.isEmpty) continue;
    final cut = cleaned.characters.take(24).toString();
    if (RegExp(r"^\p{L}[\p{L}\p{M}'’-]*$", unicode: true).hasMatch(cut)) {
      return cut;
    }
  }
  return null;
}

/// The apps the invite sheet offers one tap to (`referral_shared` methods).
enum QuickSend {
  whatsapp,
  telegram,
  sms,
  email;

  /// The `referral_shared` method and `share_result` target.
  String get method => name;
}

/// Which quick-send buttons this device can open. WhatsApp and Telegram links open the app or its
/// web page anywhere; Messages needs a phone, an iPad or a Mac; email opens the mail app.
List<QuickSend> quickSendTargets({
  TargetPlatform? platform,
  bool web = kIsWeb,
}) {
  final p = platform ?? defaultTargetPlatform;
  final mobile = p == TargetPlatform.iOS || p == TargetPlatform.android;
  final sms = mobile || (!web && p == TargetPlatform.macOS);
  return [
    QuickSend.whatsapp,
    QuickSend.telegram,
    if (sms) QuickSend.sms,
    QuickSend.email,
  ];
}

/// The address a quick-send button opens: [text] is the whole message (link included), [link] the
/// invite link alone (Telegram wants it apart). [phone] and [email] address a picked contact.
Uri quickSendUri(
  QuickSend target, {
  required String text,
  required String link,
  String? subject,
  String? phone,
  String? email,
  TargetPlatform? platform,
}) {
  final p = platform ?? defaultTargetPlatform;
  String enc(String s) => Uri.encodeComponent(s);
  switch (target) {
    case QuickSend.whatsapp:
      final digits = whatsappNumber(phone);
      return Uri.parse('https://wa.me/${digits ?? ''}?text=${enc(text)}');
    case QuickSend.telegram:
      final rest = text
          .replaceAll(link, '')
          .replaceAll(RegExp(r'[\s:]+$'), '')
          .trim();
      return Uri.parse(
        'https://t.me/share/url?url=${enc(link)}${rest.isEmpty ? '' : '&text=${enc(rest)}'}',
      );
    case QuickSend.sms:
      final to = (phone ?? '').replaceAll(RegExp(r'[^\d+]'), '');
      // iOS and macOS read "sms:<to>&body=", Android "sms:<to>?body=".
      final apple = p == TargetPlatform.iOS || p == TargetPlatform.macOS;
      return Uri.parse('sms:$to${apple ? '&' : '?'}body=${enc(text)}');
    case QuickSend.email:
      final to = (email ?? '').trim();
      return Uri.parse(
        'mailto:${to.isEmpty ? '' : enc(to).replaceAll('%40', '@')}'
        '?${subject == null ? '' : 'subject=${enc(subject)}&'}body=${enc(text)}',
      );
  }
}

/// A phone number as wa.me wants it: digits only, with the country code (a leading `00` or `+` is
/// dropped). Null for nothing usable.
String? whatsappNumber(String? phone) {
  if (phone == null) return null;
  var digits = phone.replaceAll(RegExp(r'\D'), '');
  if (digits.startsWith('00')) digits = digits.substring(2);
  return digits.length < 6 ? null : digits;
}
