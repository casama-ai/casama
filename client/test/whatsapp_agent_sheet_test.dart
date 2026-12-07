import 'package:casama/features/bots/channels_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets('WhatsApp Personal Agent connect and key rotation flows work', (tester) async {
    await setSize(tester, const Size(900, 1600));
    final backend = FakeBackend();

    await tester.pumpWidget(harness(backend, const ChannelsScreen(botId: botId)));
    await tester.pumpAndSettle();

    // Quick-connect tile is visible when no WhatsApp Personal Agent is connected.
    expect(find.byKey(const Key('whatsappAgentConnectTile')), findsOneWidget);

    await tester.tap(find.byKey(const Key('whatsappAgentConnectButton')));
    await tester.pumpAndSettle();

    // Enter API key and submit.
    await tester.enterText(find.byKey(const Key('whatsappAgentApiKey')), 'wa-secret-token');
    await tester.pump();
    await tester.tap(find.byKey(const Key('whatsappAgentSubmit')));
    await tester.pumpAndSettle();

    // Done sheet appears after connecting.
    expect(find.text('Almost done'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    // Channel now appears in the list with mode: agent and waiting status.
    expect(backend.channelList.length, 1);
    final ch = backend.channelList.first;
    expect(ch.kind, ChannelKind.whatsapp);
    expect(ch.config['mode'], 'agent');
    expect(find.byKey(Key('channel-${ch.id}')), findsOneWidget);
    expect(find.byKey(const Key('whatsappAgentConnectTile')), findsNothing);

    // Open channel detail and rotate API key.
    await tester.tap(find.byKey(Key('channel-${ch.id}')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('updateWhatsAppApiKey')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('whatsappAgentRotateApiKey')), 'wa-new-token');
    await tester.pump();
    await tester.tap(find.byKey(const Key('whatsappAgentRotateSubmit')));
    await tester.pumpAndSettle();

    expect(backend.channelActions.any((a) => a.contains('secrets:api_key')), isTrue);
  });
}
