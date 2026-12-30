import 'package:material_ui/material_ui.dart';

class AppThemes {
  static ThemeData _theme(Brightness b) {
    final dark = b == Brightness.dark;
    final bg = dark ? const Color(0xFF121212) : Colors.white;
    final ink = dark ? const Color(0xFFFAFAFA) : const Color(0xFF0A0A0A);

    final scheme = ColorScheme.fromSeed(seedColor: Colors.grey, brightness: b)
        .copyWith(
          primary: ink,
          onPrimary: bg,
          surface: dark ? const Color(0xFF181818) : Colors.white,
          onSurface: ink,
          onSurfaceVariant: dark
              ? const Color(0xFFA1A1A1)
              : const Color(0xFF6B6B6B),
          outlineVariant: dark
              ? const Color(0xFF2B2B2B)
              : const Color(0xFFE5E5E5),
        );

    return ThemeData(
      brightness: b,
      scaffoldBackgroundColor: bg,
      colorScheme: scheme,
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: scheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.4 : 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        textStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        verticalOffset: 28,
        preferBelow: false,
        waitDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  static ThemeData get light => _theme(Brightness.light);
  static ThemeData get dark => _theme(Brightness.dark);
}
