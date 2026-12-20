import 'package:flutter/material.dart';

/// Naxxtron design system — aggressive Ultron-inspired red/black theme.
class AppTheme {
  AppTheme._();

  // Dark palette
  static const slate50 = Color(0xFFFFF5F5);
  static const slate100 = Color(0xFFFEE2E2);
  static const slate200 = Color(0xFFFECACA);
  static const slate300 = Color(0xFFFCA5A5);
  static const slate400 = Color(0xFFF87171);
  static const slate500 = Color(0xFFB91C1C);
  static const slate600 = Color(0xFF7F1D1D);
  static const slate700 = Color(0xFF450A0A);
  static const slate800 = Color(0xFF1A0A0A);
  static const slate900 = Color(0xFF120606);
  static const slate950 = Color(0xFF080202);

  // Brand accents
  static const indigo = Color(0xFFD90429);
  static const indigoLight = Color(0xFFFF2D2D);
  static const success = Color(0xFF22C55E);
  static const danger = Color(0xFFFF3B30);
  static const warning = Color(0xFFFF8A00);

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: indigo,
      brightness: Brightness.dark,
      surface: slate900,
    ).copyWith(
      primary: indigoLight,
      onPrimary: Colors.white,
      secondary: const Color(0xFFFF6B6B),
      surface: slate900,
      surfaceContainerHighest: slate800,
      onSurface: const Color(0xFFFDECEC),
      onSurfaceVariant: const Color(0xFFE7BABA),
      outline: const Color(0xFF7A1E1E),
      error: danger,
    );
    return _base(scheme).copyWith(
      scaffoldBackgroundColor: slate950,
      cardColor: slate900,
    );
  }

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: indigo,
      brightness: Brightness.light,
      surface: slate50,
    ).copyWith(
      primary: const Color(0xFFB00020),
      secondary: const Color(0xFFD90429),
      surface: slate50,
      surfaceContainerHighest: Colors.white,
      onSurface: const Color(0xFF2B0A0A),
      onSurfaceVariant: const Color(0xFF7A2E2E),
      outline: const Color(0xFFE6BABA),
      error: danger,
    );
    return _base(scheme).copyWith(
      scaffoldBackgroundColor: const Color(0xFFFFF8F8),
      cardColor: Colors.white,
    );
  }

  static ThemeData _base(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outline.withValues(alpha: 0.45)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outline.withValues(alpha: 0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide(color: scheme.outline.withValues(alpha: 0.5)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outline.withValues(alpha: 0.4),
        thickness: 1,
      ),
    );
  }
}
