import 'package:flutter/material.dart';

class AppTheme {
  static const _bg = Color(0xFF0B0B0F);
  static const _surface = Color(0xFF15151C);
  static const _surface2 = Color(0xFF1E1E28);
  static const _primary = Color(0xFF7C5CFF);
  static const _secondary = Color(0xFF3EE2C9);

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _bg,
      colorScheme: const ColorScheme.dark(
        surface: _surface,
        primary: _primary,
        secondary: _secondary,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: Color(0xFFEAEAF0),
      ),
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: _bg,
        foregroundColor: Color(0xFFEAEAF0),
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surface2,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(color: Color(0xFF8E8E9A)),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: const Color(0xFFEAEAF0),
        displayColor: const Color(0xFFEAEAF0),
      ),
    );
  }
}
