import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'languages.dart';

/// Theme and language choice. On the first Android run it imports the values
/// saved by the Kotlin app.
class Settings extends ChangeNotifier {
  Settings(this._prefs);
  final SharedPreferences _prefs;

  ThemeMode get themeMode => switch (_prefs.getString('theme')) {
        'LIGHT' => ThemeMode.light,
        'SYSTEM' => ThemeMode.system,
        _ => ThemeMode.dark,
      };
  bool get contrast => _prefs.getBool('contrast') ?? false;
  String get language {
    final saved = _prefs.getString('lang');
    return languages.any((l) => l.code == saved) ? saved! : 'ar';
  }

  static Future<Settings> load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!(prefs.getBool('migrated') ?? false)) {
      try {
        const channel = MethodChannel('lait_pro/legacy_prefs');
        final old = await channel.invokeMapMethod<String, Object?>('read') ?? {};
        for (final e in old.entries) {
          final v = e.value;
          if (v is bool) await prefs.setBool(e.key, v);
          if (v is String) await prefs.setString(e.key, v);
        }
        await prefs.setBool('migrated', true);
      } on MissingPluginException {
        // iOS and tests: there is no old app data.
        await prefs.setBool('migrated', true);
      } on PlatformException catch (e) {
        debugPrint('Legacy settings import failed: $e'); // retried next launch
      }
    }
    return Settings(prefs);
  }

  Future<void> setThemeMode(ThemeMode m) => _save(_prefs.setString('theme', m.name.toUpperCase()));
  Future<void> setContrast(bool v) => _save(_prefs.setBool('contrast', v));
  Future<void> setLanguage(String v) => _save(_prefs.setString('lang', v));
  Future<void> _save(Future<bool> write) async {
    await write;
    notifyListeners();
  }
}
