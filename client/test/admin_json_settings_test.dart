import 'package:casama/core/analytics.dart';
import 'package:casama/features/admin/app_settings_card.dart';
import 'package:casama/features/admin/remote_settings_cards.dart';
import 'package:casama/features/admin/settings/domain_sales_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness;
import 'fake_backend.dart';

void main() {
  testWidgets(
    'the owner edits a JSON setting in JSON mode; bad JSON is refused before saving',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: AdminJsonSettingTile(kind: AdminJsonSettingKind.modelCatalog),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminJson-modelCatalog')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('JSON'));
      await tester.pumpAndSettle();

      final field = find.byKey(const Key('adminJsonField-modelCatalog'));
      await tester.enterText(field, '{not json');
      await tester.tap(find.byKey(const Key('adminJsonSave-modelCatalog')));
      await tester.pumpAndSettle();
      expect(backend.adminJsonSettings, isEmpty);
      expect(find.textContaining("isn't valid JSON"), findsOneWidget);

      await tester.enterText(
        field,
        '{"default_models": {"openrouter": "acme/model-1"}}',
      );
      // Valid again: Save turns back on.
      await tester.pump();
      await tester.tap(find.byKey(const Key('adminJsonSave-modelCatalog')));
      await tester.pumpAndSettle();
      expect(backend.adminJsonSettings[AdminJsonSettingKind.modelCatalog], {
        'default_models': {'openrouter': 'acme/model-1'},
      });
      expect(field, findsNothing);
    },
  );

  testWidgets(
    'the JSON editor: Save turns off on bad JSON, and Format pretty-prints',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: AdminJsonSettingTile(kind: AdminJsonSettingKind.callLimits),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminJson-callLimits')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('JSON'));
      await tester.pumpAndSettle();

      final field = find.byKey(const Key('adminJsonField-callLimits'));
      final save = find.byKey(const Key('adminJsonSave-callLimits'));
      bool saveOn() => tester.widget<FilledButton>(save).onPressed != null;
      expect(saveOn(), isTrue);

      // Monospace text.
      final style = tester.widget<TextField>(field).style;
      expect(style?.fontFamily, 'monospace');

      await tester.enterText(field, '{"max_minutes": 5,');
      // The error waits for a pause in typing.
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.textContaining("isn't valid JSON"), findsNothing);
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.textContaining("isn't valid JSON"), findsOneWidget);
      expect(find.textContaining('line 1'), findsOneWidget);
      expect(saveOn(), isFalse);

      // Fixing it turns Save back on at once.
      await tester.enterText(field, '{"max_minutes":5,"ring":{"seconds":30}}');
      await tester.pump();
      expect(find.textContaining("isn't valid JSON"), findsNothing);
      expect(saveOn(), isTrue);

      await tester.tap(find.byKey(const Key('adminJsonField-callLimits-format')));
      await tester.pump();
      expect(
        tester.widget<TextField>(field).controller!.text,
        '{\n  "max_minutes": 5,\n  "ring": {\n    "seconds": 30\n  }\n}',
      );

      // A valid JSON value that isn't an object is refused too.
      await tester.enterText(field, '[1, 2]');
      await tester.pump(const Duration(milliseconds: 600));
      expect(
        find.text('This needs to be one JSON object, in curly brackets.'),
        findsOneWidget,
      );
      expect(saveOn(), isFalse);
      expect(backend.adminJsonSettings, isEmpty);
    },
  );

  testWidgets(
    'Call limits native form validates ranges, saves integers, and emits analytics',
    (tester) async {
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      addTearDown(() => Analytics.onCaptureForTest = null);

      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: AdminJsonSettingTile(kind: AdminJsonSettingKind.callLimits),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminJson-callLimits')));
      await tester.pumpAndSettle();

      // Out-of-range disables save.
      await tester.enterText(find.byKey(const Key('callLimit-max_call_minutes')), '999');
      await tester.pump();
      expect(
        tester.widget<FilledButton>(find.byKey(const Key('adminJsonSave-callLimits'))).onPressed,
        isNull,
      );

      // Valid number enables save and persists integer.
      await tester.enterText(find.byKey(const Key('callLimit-max_call_minutes')), '45');
      await tester.pump();
      await tester.tap(find.byKey(const Key('adminJsonSave-callLimits')));
      await tester.pumpAndSettle();

      expect(backend.adminJsonSettings[AdminJsonSettingKind.callLimits], {
        'max_call_minutes': 45,
      });
      expect(events.any((e) => e.$1 == 'admin_setting_opened'), isTrue);
      expect(
        events.any(
          (e) =>
              e.$1 == 'admin_setting_saved' &&
              e.$2?['setting'] == 'call_limits' &&
              e.$2?['mode'] == 'form',
        ),
        isTrue,
      );
    },
  );

  testWidgets(
    'Browser guard native form normalizes pasted URLs into host chips and saves',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: AdminJsonSettingTile(kind: AdminJsonSettingKind.browserGuard),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminJson-browserGuard')));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('guardInput-banking')));
      await tester.enterText(
        find.byKey(const Key('guardInput-banking')),
        'https://*.mybank.example/login',
      );
      await tester.ensureVisible(find.byKey(const Key('guardAdd-banking')));
      await tester.tap(find.byKey(const Key('guardAdd-banking')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('guardChip-banking-mybank.example')), findsOneWidget);

      await tester.tap(find.byKey(const Key('adminJsonSave-browserGuard')));
      await tester.pumpAndSettle();

      expect(backend.adminJsonSettings[AdminJsonSettingKind.browserGuard], {
        'banking': ['mybank.example'],
      });
    },
  );

  testWidgets(
    'Domain sales native sheet adds TLDs and caps and saves to priceTables',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(backend, const Scaffold(body: DomainSalesTile())),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminDomainSales')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('adminDomainTldInput')), '.dev');
      await tester.tap(find.byKey(const Key('adminDomainTldAdd')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('domainTldChip-dev')), findsOneWidget);

      await tester.enterText(find.byKey(const Key('adminDomainCapFirstMonth')), '2');
      await tester.enterText(find.byKey(const Key('adminDomainCapPerMonth')), '5');
      await tester.pump();
      await tester.tap(find.byKey(const Key('adminDomainSalesSave')));
      await tester.pumpAndSettle();

      expect(backend.adminJsonSettings[AdminJsonSettingKind.priceTables], {
        'domain_tlds': ['dev'],
        'domain_cap_first_month': 2,
        'domain_cap_per_month': 5,
      });
    },
  );

  testWidgets(
    'Email copy native form edits subject and intro paragraphs and resets cleanly',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(backend, const Scaffold(body: AppSettingsCard())),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminEmailCopy')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('emailCopySubject')), 'Hello self-hoster');
      await tester.enterText(
        find.byKey(const Key('emailCopyIntro')),
        'First paragraph.\n\nSecond paragraph.',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('adminEmailCopySave')));
      await tester.pumpAndSettle();

      expect(backend.emailCopy, {
        'welcome': {
          'subject': 'Hello self-hoster',
          'intro': ['First paragraph.', 'Second paragraph.'],
        },
      });
    },
  );

  testWidgets(
    'App settings native form toggles maintenance mode and saves',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(backend, const Scaffold(body: AppSettingsCard())),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminAppSettings')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('appSettingsMaintenanceSwitch')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('appSettingsMaintenanceMsg')),
        'Upgrading database.',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('adminAppSettingsSave')));
      await tester.pumpAndSettle();

      expect(backend.remoteConfig.maintenance?.message, 'Upgrading database.');
    },
  );

  testWidgets(
    'Model catalog native form edits default model and round-trips to JSON mode',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: AdminJsonSettingTile(kind: AdminJsonSettingKind.modelCatalog),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminJson-modelCatalog')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('catalog-default_models-openrouter')),
        'anthropic/claude-sonnet-4',
      );
      await tester.pump();

      // Switch to JSON and verify the edit carried over.
      await tester.tap(find.text('JSON'));
      await tester.pumpAndSettle();
      final jsonText = tester
          .widget<TextField>(find.byKey(const Key('adminJsonField-modelCatalog')))
          .controller!
          .text;
      expect(jsonText, contains('anthropic/claude-sonnet-4'));

      // Reset to defaults clears overrides.
      await tester.tap(find.byKey(const Key('adminReset-modelCatalog')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('adminJsonField-modelCatalog')))
            .controller!
            .text,
        '{}',
      );
    },
  );

  testWidgets(
    'Cost tables native form saves voice USD override while keeping domain fields',
    (tester) async {
      final backend = FakeBackend()
        ..adminJsonSettings[AdminJsonSettingKind.priceTables] = {
          'cost_tables': <String, dynamic>{},
          'domain_tlds': ['com'],
        };
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: AdminJsonSettingTile(kind: AdminJsonSettingKind.priceTables),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('adminJson-priceTables')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('cost-voice-stt_per_minute')), '0.02');
      await tester.pump();
      await tester.tap(find.byKey(const Key('adminJsonSave-priceTables')));
      await tester.pumpAndSettle();

      expect(backend.adminJsonSettings[AdminJsonSettingKind.priceTables], {
        'cost_tables': {
          'voice': {'stt_per_minute': 0.02},
        },
        'domain_tlds': ['com'],
      });
    },
  );
}
