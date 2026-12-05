import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import 'invite_ask.dart';
import 'invite_links.dart';
import 'invite_share_sheet.dart' show sendInviteVia;

/// From Contacts (docs/SHARE-GROWTH-PLAN.md §2.3, decision 5): the system's contact picker, then
/// Messages, WhatsApp or Email to that friend. Only the first name the invite page greets goes on
/// the link; the number, the address and everything else stay on the device and are never logged.
///
/// Phones only: iOS's picker needs no permission; Android asks for contacts access when tapped.
/// The Mac has no system picker, and the web, Windows and Linux have no contacts.

/// A picked contact: what the invite needs, nothing more.
@immutable
class InviteContact {
  const InviteContact({
    this.firstName,
    this.phones = const [],
    this.emails = const [],
  });
  final String? firstName;
  final List<String> phones;
  final List<String> emails;
}

/// Why picking ended without a contact.
enum InviteContactFailure { denied, cancelled, unsupported }

/// Whether this device offers From Contacts.
bool inviteContactsSupported({TargetPlatform? platform, bool web = kIsWeb}) {
  final p = platform ?? defaultTargetPlatform;
  return !web && (p == TargetPlatform.iOS || p == TargetPlatform.android);
}

/// Picks one contact. Overridable in tests. Returns the contact, or why there's none.
@visibleForTesting
Future<(InviteContact?, InviteContactFailure?)> Function() pickInviteContact =
    _pickContact;

Future<(InviteContact?, InviteContactFailure?)> _pickContact() async {
  if (!inviteContactsSupported()) {
    return (null, InviteContactFailure.unsupported);
  }
  try {
    // Android reads the number and address only with contacts access; iOS's picker needs none.
    if (defaultTargetPlatform == TargetPlatform.android) {
      final s = await FlutterContacts.permissions.request(PermissionType.read);
      if (s != PermissionStatus.granted && s != PermissionStatus.limited) {
        return (null, InviteContactFailure.denied);
      }
      Analytics.log('invite_contacts_result', {'status': 'granted'});
    }
    final c = await FlutterContacts.native.showPicker(
      properties: {
        ContactProperty.name,
        ContactProperty.phone,
        ContactProperty.email,
      },
    );
    if (c == null) return (null, InviteContactFailure.cancelled);
    return (
      InviteContact(
        firstName: contactFirstName(
          first: c.name?.first,
          display: c.displayName,
        ),
        phones: [
          for (final p in c.phones)
            if (p.number.trim().isNotEmpty) p.number.trim(),
        ].take(3).toList(),
        emails: [
          for (final e in c.emails)
            if (e.address.trim().isNotEmpty) e.address.trim(),
        ].take(2).toList(),
      ),
      null,
    );
  } catch (_) {
    return (null, InviteContactFailure.cancelled);
  }
}

/// The whole flow from the invite sheet. Says whether an invite went out.
Future<bool> inviteFromContacts(
  BuildContext context,
  Referral r, {
  required InvitePlace place,
}) async {
  final (contact, failure) = await pickInviteContact();
  if (!context.mounted) return false;
  if (contact == null) {
    Analytics.log('invite_contacts_result', {
      'status': (failure ?? InviteContactFailure.cancelled).name,
    });
    if (failure == InviteContactFailure.denied) {
      showToast(
        context,
        context.l10n.inviteContactsDenied,
        kind: ToastKind.warning,
        action: SnackBarAction(
          label: context.l10n.inviteContactsOpenSettings,
          onPressed: () =>
              FlutterContacts.permissions.openSettings().catchError((_) {}),
        ),
      );
    }
    return false;
  }
  if (contact.phones.isEmpty && contact.emails.isEmpty) {
    Analytics.log('invite_contacts_result', {'status': 'no_number'});
    showToast(context, context.l10n.inviteContactsNone);
    return false;
  }
  Analytics.log('invite_contacts_result', {'status': 'picked'});
  final sent = await showAdaptiveSheet<bool>(
    context: context,
    dialogMaxWidth: 460,
    builder: (_) =>
        InviteContactSheet(referral: r, contact: contact, place: place),
  );
  return sent ?? false;
}

/// "Send to Maya": a row for each way to reach the picked friend.
class InviteContactSheet extends StatelessWidget {
  const InviteContactSheet({
    super.key,
    required this.referral,
    required this.contact,
    required this.place,
  });

  final Referral referral;
  final InviteContact contact;
  final InvitePlace place;

  Future<void> _send(
    BuildContext context,
    QuickSend q, {
    String? phone,
    String? email,
  }) async {
    final name = contact.firstName;
    final ok = await sendInviteVia(
      context,
      q,
      text: inviteShareText(context, referral, name: name),
      link: invitedLinkFor(context, referral.link!, name),
      place: place,
      named: invitedName(name) != null,
      method: 'contacts',
      phone: phone,
      email: email,
    );
    if (ok && context.mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sms = quickSendTargets().contains(QuickSend.sms);
    final name = contact.firstName;
    return SingleChildScrollView(
      key: const Key('inviteContactSheet'),
      padding: const EdgeInsets.fromLTRB(0, 0, 0, AppSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SheetTitle(
            name != null
                ? l10n.inviteContactsTitle(name)
                : l10n.inviteContactsTitlePlain,
            subtitle: l10n.inviteContactsBody,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
            child: GroupedCard(
              children: [
                for (final (i, phone) in contact.phones.indexed) ...[
                  if (sms)
                    GroupedTile(
                      key: Key('inviteContactSms-$i'),
                      icon: LucideIcons.messageSquareText,
                      iconColor: const Color(0xFF34C759),
                      title: l10n.inviteSendMessages,
                      subtitle: phone,
                      onTap: () => _send(context, QuickSend.sms, phone: phone),
                    ),
                  if (whatsappNumber(phone) != null)
                    GroupedTile(
                      key: Key('inviteContactWhatsApp-$i'),
                      icon: LucideIcons.messageCircle,
                      iconColor: const Color(0xFF25D366),
                      title: l10n.inviteSendWhatsApp,
                      subtitle: phone,
                      onTap: () =>
                          _send(context, QuickSend.whatsapp, phone: phone),
                    ),
                ],
                for (final (i, email) in contact.emails.indexed)
                  GroupedTile(
                    key: Key('inviteContactEmail-$i'),
                    icon: LucideIcons.mail,
                    iconColor: const Color(0xFF3B82F6),
                    title: l10n.inviteSendEmail,
                    subtitle: email,
                    onTap: () => _send(context, QuickSend.email, email: email),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
