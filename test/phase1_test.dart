import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lait_pro/app.dart';
import 'package:lait_pro/core/firebase.dart';
import 'package:lait_pro/core/languages.dart';
import 'package:lait_pro/core/settings.dart';
import 'package:lait_pro/core/strings.dart';
import 'package:lait_pro/core/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every language has the same keys as Arabic', () async {
    final ar = (await loadStrings('ar')).keys.toSet();
    for (final l in languages) {
      expect((await loadStrings(l.code)).keys.toSet(), ar, reason: l.code);
    }
  });

  test('theme colours match the Kotlin app', () {
    expect(buildTheme(dark: true, contrast: false).scaffoldBackgroundColor, const Color(0xFF000000));
    expect(buildTheme(dark: false, contrast: false).scaffoldBackgroundColor, const Color(0xFFF4F4F5));
    expect(buildTheme(dark: true, contrast: true).colorScheme.secondary, const Color(0xFF7289DA));
  });

  testWidgets('starts dark, Arabic, RTL; switches to LTR', (tester) async {
    SharedPreferences.setMockInitialValues({'migrated': true});
    final settings = await Settings.load();
    await tester.pumpWidget(LaitProApp(settings: settings, firebase: FirebaseStatus.notConfigured));
    await tester.pumpAndSettle();
    final title = find.text('LAIT PRO · Phase 1 test');
    expect(settings.themeMode, ThemeMode.dark);
    expect(Directionality.of(tester.element(title)), TextDirection.rtl);
    await settings.setLanguage('en');
    await tester.pumpAndSettle();
    expect(Directionality.of(tester.element(title)), TextDirection.ltr);
  });
}
