import 'package:flutter/material.dart';

// Values copied from ui/theme/Theme.kt and Color.kt
class Brand {
  static const emerald = Color(0xFF10B981), amber = Color(0xFFF59E0B), indigo = Color(0xFF5865F2), cyan = Color(0xFF06B6D4), orange = Color(0xFFF97316), teal = Color(0xFF0D9488);
}

ThemeData buildTheme({required bool dark, required bool contrast}) {
  Color c(int d, int dh, int l, int lh) => Color(dark ? (contrast ? dh : d) : (contrast ? lh : l));
  final primary = c(0xFFFFFFFF, 0xFFFFFFFF, 0xFF09090B, 0xFF000000);
  final onPrimary = c(0xFF000000, 0xFF000000, 0xFFFFFFFF, 0xFFFFFFFF);
  final background = c(0xFF000000, 0xFF000000, 0xFFF4F4F5, 0xFFFFFFFF);
  final scheme = ColorScheme(
    brightness: dark ? Brightness.dark : Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: c(0xFF262626, 0xFF3F3F46, 0xFFE4E4E7, 0xFFE4E4E7),
    onPrimaryContainer: c(0xFFFFFFFF, 0xFFFFFFFF, 0xFF09090B, 0xFF000000),
    secondary: c(0xFF5865F2, 0xFF7289DA, 0xFF5865F2, 0xFF4752C4),
    onSecondary: c(0xFFFFFFFF, 0xFF000000, 0xFFFFFFFF, 0xFFFFFFFF),
    tertiary: c(0xFFA1A1AA, 0xFFD4D4D8, 0xFF52525B, 0xFF3F3F46),
    error: c(0xFFF2B8B5, 0xFFF2B8B5, 0xFFB3261E, 0xFFB3261E),
    onError: c(0xFF601410, 0xFF601410, 0xFFFFFFFF, 0xFFFFFFFF),
    surface: c(0xFF121212, 0xFF0D0D0E, 0xFFFFFFFF, 0xFFFFFFFF),
    onSurface: c(0xFFFAFAFA, 0xFFFFFFFF, 0xFF09090B, 0xFF000000),
    surfaceContainerHighest: c(0xFF1E1E1E, 0xFF18181B, 0xFFE4E4E7, 0xFFF4F4F5),
    onSurfaceVariant: c(0xFFD4D4D8, 0xFFE4E4E7, 0xFF3F3F46, 0xFF18181B),
    outline: c(0xFF2E2E32, 0xFF71717A, 0xFFD4D4D8, 0xFF27272A),
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: background,
    fontFamily: 'Roboto',
    textTheme: const TextTheme(bodyLarge: TextStyle(fontSize: 16, height: 1.5, letterSpacing: 0.5)),
  );
}
