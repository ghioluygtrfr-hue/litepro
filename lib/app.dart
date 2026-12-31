import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/firebase.dart';
import 'core/languages.dart';
import 'core/settings.dart';
import 'core/theme.dart';
import 'features/startup/design_check_screen.dart';

class LaitProApp extends StatelessWidget {
  const LaitProApp({super.key, required this.settings, required this.firebase});
  final Settings settings;
  final FirebaseStatus firebase;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: settings,
        builder: (context, _) => MaterialApp(
          title: 'LAIT PRO',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(dark: false, contrast: settings.contrast),
          darkTheme: buildTheme(dark: true, contrast: settings.contrast),
          themeMode: settings.themeMode,
          locale: Locale(settings.language),
          supportedLocales: [for (final l in languages) Locale(l.code)],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: DesignCheckScreen(settings: settings, firebase: firebase),
        ),
      );
}
