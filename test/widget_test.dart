import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellnote/main.dart';
import 'package:wellnote/services/device_authenticator.dart';
import 'package:wellnote/services/health_vault.dart';

import 'support/memory_vault_key_storage.dart';

class _PassingAuthenticator implements DeviceAuthenticator {
  @override
  Future<bool> authenticate(String reason) async => true;

  @override
  Future<bool> isDeviceSupported() async => true;
}

Future<void> _pumpWellnote(
  WidgetTester tester, {
  Locale? locale,
  bool dismissGuide = true,
}) async {
  final vault = HealthVault(keyStorage: MemoryVaultKeyStorage());
  await tester.pumpWidget(
    WellnoteApp(
      key: ObjectKey(vault),
      locale: locale,
      vault: vault,
      authenticator: _PassingAuthenticator(),
    ),
  );
  await tester.pumpAndSettle();
  if (find.byType(SelectableText).evaluate().isNotEmpty) {
    final phrase = tester
        .widget<SelectableText>(find.byType(SelectableText))
        .data!;
    await tester.enterText(find.byType(TextField).first, phrase);
    await tester.ensureVisible(find.byType(FilledButton).first);
    await tester.tap(find.byType(FilledButton).first);
    await tester.pumpAndSettle();
  }
  if (dismissGuide && find.byType(Dialog).evaluate().isNotEmpty) {
    await tester.tap(find.byType(TextButton).first);
    await tester.pumpAndSettle();
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('shows an empty import state and switches tabs', (tester) async {
    await _pumpWellnote(tester);

    expect(find.text('Bring your records together'), findsOneWidget);
    expect(find.text('Import CSV'), findsOneWidget);

    await tester.tap(find.text('Trends'));
    await tester.pumpAndSettle();

    expect(find.text('No numeric results to chart'), findsOneWidget);
  });

  testWidgets('first-use guide explains profiles and all four tabs', (
    tester,
  ) async {
    await _pumpWellnote(tester, dismissGuide: false);

    expect(find.text('A quick tour'), findsOneWidget);
    final guide = find.byType(Dialog);
    expect(
      find.descendant(of: guide, matching: find.text('Profiles and overview')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: guide,
        matching: find.textContaining('separate logins'),
      ),
      findsOneWidget,
    );

    for (final title in ['Lab results', 'Trends', 'Visit summary']) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: guide, matching: find.text(title)),
        findsOneWidget,
      );
    }

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getBool('wellnote.app-guide-seen.v1'), isTrue);
  });

  testWidgets('app guide can be reopened from the options menu', (
    tester,
  ) async {
    await _pumpWellnote(tester);

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tabs & profiles'));
    await tester.pumpAndSettle();

    expect(find.text('A quick tour'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
  });

  testWidgets('offers CSV import when the profile already has results', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'wellnote.profiles.v1': '[{"id":"p1","name":"Alex"}]',
      'wellnote.selected-profile.v1': 'p1',
      'wellnote.profile.p1.results.v1': '[{"date":"2026-12-01","marker":"Glucose","value":"92","unit":"mg/dL"}]',
    });

    await _pumpWellnote(tester);
    tester
        .widget<NavigationBar>(find.byType(NavigationBar))
        .onDestinationSelected!(1);
    await tester.pumpAndSettle();

    expect(find.text('Glucose'), findsOneWidget);
    expect(find.text('Import CSV'), findsOneWidget);
    final importButton = tester.widget<OutlinedButton>(
      find.ancestor(
        of: find.text('Import CSV'),
        matching: find.byType(OutlinedButton),
      ),
    );
    expect(importButton.onPressed, isNotNull);
  });

  testWidgets('creates and switches to a separate profile', (tester) async {
    await _pumpWellnote(tester);

    await tester.tap(find.byTooltip('Switch profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add a profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Child');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.text('Child'), findsOneWidget);
    expect(find.text('Bring your records together'), findsOneWidget);
  });

  testWidgets('hides health records when the app is backgrounded', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'wellnote.profiles.v1': '[{"id":"p1","name":"Alex"}]',
      'wellnote.selected-profile.v1': 'p1',
      'wellnote.profile.p1.results.v1': '[{"date":"2026-12-01","marker":"Glucose","value":"92","unit":"mg/dL"}]',
    });

    await _pumpWellnote(tester);
    tester
        .widget<NavigationBar>(find.byType(NavigationBar))
        .onDestinationSelected!(1);
    await tester.pumpAndSettle();
    expect(find.text('Glucose'), findsOneWidget);
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Privacy & storage'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Each profile’s lab results'), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(find.text('Wellnote is locked'), findsOneWidget);
    expect(find.text('Glucose'), findsNothing);
    expect(find.textContaining('Each profile’s lab results'), findsNothing);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Glucose'), findsOneWidget);
  });

  testWidgets('uses each requested app locale', (tester) async {
    const localizedHeadlines = [
      (Locale('pt', 'BR'), 'Reúna seus registros', 'Perfis e visão geral'),
      (Locale('pt', 'PT'), 'Reúna os seus registos', 'Perfis e visão geral'),
      (Locale('es', 'ES'), 'Reúne tus informes', 'Perfiles y resumen'),
      (Locale('zh', 'CN'), '汇总您的检验记录', '档案与概览'),
    ];

    for (final (locale, headline, guideTitle) in localizedHeadlines) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      SharedPreferences.setMockInitialValues({});
      await _pumpWellnote(tester, locale: locale, dismissGuide: false);
      expect(find.text(headline), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.text(guideTitle),
        ),
        findsOneWidget,
      );
      await tester.tap(find.byType(TextButton).first);
      await tester.pumpAndSettle();
    }
  });

  testWidgets('toggles and persists the dark theme', (tester) async {
    await _pumpWellnote(tester);

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Use dark theme'));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('wellnote.theme-mode.v1'), 'dark');
  });

  testWidgets('restores a previously selected dark theme', (tester) async {
    SharedPreferences.setMockInitialValues({'wellnote.theme-mode.v1': 'dark'});

    await _pumpWellnote(tester);

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('changes and persists the app language', (tester) async {
    await _pumpWellnote(tester);

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Português (Brasil)'));
    await tester.pumpAndSettle();

    expect(find.text('Reúna seus registros'), findsOneWidget);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('wellnote.locale.v1'), 'pt-BR');
  });

  testWidgets('restores the selected app language', (tester) async {
    SharedPreferences.setMockInitialValues({'wellnote.locale.v1': 'zh-CN'});

    await _pumpWellnote(tester);

    expect(find.text('汇总您的检验记录'), findsOneWidget);
  });

  testWidgets('shows a private export warning before creating the PDF', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'wellnote.profiles.v1': '[{"id":"p1","name":"Alex"}]',
      'wellnote.selected-profile.v1': 'p1',
      'wellnote.profile.p1.results.v1': '[{"date":"2026-12-01","marker":"Glucose","value":"92","unit":"mg/dL"}]',
    });

    await _pumpWellnote(tester);
    await tester.tap(find.text('Visit summary'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export PDF'));
    await tester.pumpAndSettle();

    expect(find.text('Export visit summary?'), findsOneWidget);
    expect(
      find.textContaining('The PDF includes all results for Alex'),
      findsOneWidget,
    );
    expect(find.text('Continue'), findsOneWidget);
  });
}
