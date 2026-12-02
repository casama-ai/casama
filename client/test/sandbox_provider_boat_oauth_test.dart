import 'package:casama/core/providers.dart';
import 'package:casama/core/sign_in_sheet.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/features/settings/sandbox_provider_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_backend.dart';

class _FixedOrg extends SelectedOrg {
  @override
  String? build() => 'org-1';
}

class _OAuthSandboxBackend extends FakeBackend {
  _OAuthSandboxBackend({required this.initialView});

  Map<String, dynamic> initialView;
  String? startedProvider;

  @override
  Future<Map<String, dynamic>> workspaceSandboxProvider(String orgId) async => initialView;

  @override
  Future<Map<String, dynamic>> startWorkspaceSandboxProviderOAuth(
    String orgId,
    String provider, {
    String? apiUrl,
    bool returnToApp = false,
  }) async {
    startedProvider = provider;
    final url = switch (provider) {
      'railway' => 'https://backboard.railway.com/oauth/auth?client_id=test',
      'digitalocean' => 'https://cloud.digitalocean.com/v1/oauth/authorize?client_id=test',
      _ => 'https://boat.dev/api/boat/oauth2/authorize?client_id=test',
    };
    return {
      'flow_id': 'flow-$provider',
      'url': url,
      'expires_at': DateTime.now().add(const Duration(minutes: 10)).toIso8601String(),
    };
  }

  @override
  Future<Map<String, dynamic>> workspaceSandboxProviderOAuthStatus(
    String orgId,
    String provider,
    String flowId,
  ) async => {
    'status': 'completed',
    'missing_scopes': <String>[],
    'provider_view': initialView,
  };
}

Map<String, dynamic> _providerView({
  required String activeProvider,
  String? account,
  String? projectName,
  List<String> missingScopes = const [],
}) => {
  'provider': activeProvider,
  'defaultProvider': 'docker',
  'values': <String, dynamic>{},
  'savedSecrets': activeProvider == 'default' ? <String, dynamic>{} : {'apiKey': true},
  'byoEnabled': true,
  'oauthProviders': ['boat', 'railway', 'digitalocean'],
  'oauth': activeProvider == 'default'
      ? null
      : {
          'connected': true,
          'provider': activeProvider,
          'account': ?account,
          'projectName': ?projectName,
          'scope': 'read write',
          'missingScopes': missingScopes,
        },
  'providers': [
    {
      'id': 'boat',
      'displayName': 'Boat',
      'tagline': 'Full KVM Linux VMs in Europe',
      'pricingHint': '\$20/mo credit',
      'docsUrl': 'https://boat.dev',
      'perWorkspace': true,
      'oauthSupported': true,
      'fields': [
        {'key': 'apiKey', 'label': 'API key', 'kind': 'secret', 'required': true, 'placeholder': 'boat_...'},
      ],
    },
    {
      'id': 'railway',
      'displayName': 'Railway',
      'tagline': 'Run each bot computer as a Railway service',
      'pricingHint': 'Usage-based',
      'docsUrl': 'https://docs.railway.com',
      'perWorkspace': true,
      'oauthSupported': true,
      'fields': [
        {'key': 'apiToken', 'label': 'API token', 'kind': 'secret', 'required': true},
        {'key': 'projectId', 'label': 'Project ID', 'kind': 'text', 'required': true},
        {'key': 'environmentId', 'label': 'Environment ID', 'kind': 'text', 'required': true},
      ],
    },
    {
      'id': 'digitalocean',
      'displayName': 'DigitalOcean',
      'tagline': 'Run bot computers on your own DigitalOcean account',
      'pricingHint': 'Billed to your DigitalOcean account',
      'docsUrl': 'https://docs.digitalocean.com',
      'perWorkspace': true,
      'oauthSupported': true,
      'fields': [
        {'key': 'token', 'label': 'API token', 'kind': 'secret', 'required': true},
      ],
    },
  ],
};

void main() {
  testWidgets('SandboxProviderScreen supports Boat, Railway, and DigitalOcean OAuth cards', (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final prevOpen = openInBrowser;
    Uri? openedUri;
    openInBrowser = (uri) async {
      openedUri = uri;
    };
    addTearDown(() => openInBrowser = prevOpen);

    // 1. Railway connected with auto-discovered project name
    final backend = _OAuthSandboxBackend(
      initialView: _providerView(
        activeProvider: 'railway',
        account: 'Oliver Railway',
        projectName: 'Casama Computers',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          selectedOrgIdProvider.overrideWith(_FixedOrg.new),
        ],
        child: const MaterialApp(
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SandboxProviderScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Connected to Railway (Oliver Railway · Casama Computers)'), findsOneWidget);
    expect(find.text('Reconnect with Railway'), findsOneWidget);
    expect(find.text('Or connect with a Railway API key instead'), findsOneWidget);
    expect(find.text('API token *'), findsNothing);

    await tester.tap(find.text('Or connect with a Railway API key instead'));
    await tester.pumpAndSettle();
    expect(find.text('API token *'), findsOneWidget);

    await tester.tap(find.text('Reconnect with Railway'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(backend.startedProvider, 'railway');
    expect(openedUri?.host, 'backboard.railway.com');

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
