import 'package:casama/features/integrations/app_accounts.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The customer's build 128 round: a connected Gmail account was labelled "account_1" (the bots'
/// account key) in Integrations > Gmail.
void main() {
  late AppLocalizations l10n;
  setUpAll(
    () async => l10n = await AppLocalizations.delegate.load(const Locale('en')),
  );

  ConnectedAppAccount account({
    String? label,
    String? identifier,
    String? key,
  }) => ConnectedAppAccount(
    id: 'a1',
    integrationId: 'hub',
    isHub: true,
    appKey: 'gmail',
    toolkit: 'gmail',
    label: label,
    identifier: identifier,
    accountKey: key,
    isDefault: true,
    isConnected: true,
    hasError: false,
    botIds: const [],
  );

  test('an account shows its email address', () {
    final a = account(identifier: 'me@example.com', key: 'account_1');
    expect(a.title(l10n), 'me@example.com');
    expect(a.summary(l10n), 'me@example.com');
    expect(a.hasIdentity, isTrue);
  });

  test('a name the person gave comes first, with the address beside it', () {
    final a = account(label: 'Work', identifier: 'me@example.com', key: 'work');
    expect(a.title(l10n), 'Work');
    expect(a.summary(l10n), 'Work · me@example.com');
  });

  test('with neither, it is "Account 1", never the account key', () {
    expect(account(key: 'account_1').title(l10n), 'Account 1');
    expect(account(key: 'account_2').summary(l10n), 'Account 2');
    expect(account(key: 'acct_kx3').title(l10n), 'Account 1');
    expect(account().title(l10n), 'Account 1');
    expect(account(key: 'account_1').hasIdentity, isFalse);
  });

  test('numbered accounts sort after named ones, by number', () {
    final list = [
      account(key: 'account_2'),
      account(identifier: 'b@example.com'),
      account(key: 'account_1'),
    ]..sort((a, b) => a.sortKey.compareTo(b.sortKey));
    expect(
      [for (final a in list) a.title(l10n)],
      ['b@example.com', 'Account 1', 'Account 2'],
    );
  });
}
