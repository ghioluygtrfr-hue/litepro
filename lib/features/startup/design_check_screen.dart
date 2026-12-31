import 'package:flutter/material.dart';
import '../../core/firebase.dart';
import '../../core/languages.dart';
import '../../core/settings.dart';
import '../../core/theme.dart';

/// TEMPORARY Phase 1 screen for checking branding on devices. Not part of the
/// original app; Phase 2 replaces it with the real sign-in screen.
class DesignCheckScreen extends StatelessWidget {
  const DesignCheckScreen({super.key, required this.settings, required this.firebase});
  final Settings settings;
  final FirebaseStatus firebase;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LAIT PRO · Phase 1 test')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Center(child: Image.asset('assets/branding/logo.png', width: 128, height: 128)),
        const SizedBox(height: 16),
        Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
          for (final c in [Brand.emerald, Brand.amber, Brand.indigo, Brand.cyan, Brand.orange, Brand.teal])
            CircleAvatar(backgroundColor: c, radius: 16),
        ]),
        const SizedBox(height: 16),
        SegmentedButton<ThemeMode>(
          segments: const [
            ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode)),
            ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode)),
            ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.settings_suggest)),
          ],
          selected: {settings.themeMode},
          onSelectionChanged: (s) => settings.setThemeMode(s.first),
        ),
        SwitchListTile(title: const Text('High contrast'), value: settings.contrast, onChanged: settings.setContrast),
        DropdownButton<String>(
          isExpanded: true,
          value: settings.language,
          items: [for (final l in languages) DropdownMenuItem(value: l.code, child: Text('${l.flag}  ${l.name}'))],
          onChanged: (v) => settings.setLanguage(v!),
        ),
        ListTile(
          leading: const Icon(Icons.cloud),
          title: Text('Firebase: ${firebase.name}'),
          subtitle: const Text('Database access is not verified until sign-in (Phase 2).'),
        ),
      ]),
    );
  }
}
