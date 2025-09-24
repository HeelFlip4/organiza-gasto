import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.blue[600],
    colorScheme: ColorScheme.light(
      primary: Colors.blue[600]!,
      secondary: Colors.blueAccent,
      background: const Color(0xFFF3F4F6),
      onBackground: Colors.black,
      error: const Color(0xFFEF4444),
      primaryContainer: const Color(0xFF10B981),
    ),
    cardTheme: CardThemeData( // <-- CORRIGIDO AQUI
      color: const Color(0xFFF3F4F6),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF111827),
    primaryColor: Colors.blue[400],
    colorScheme: ColorScheme.dark(
      primary: Colors.blue[400]!,
      secondary: Colors.lightBlueAccent,
      background: const Color(0xFF1F2937),
      onBackground: Colors.white,
      error: const Color(0xFFF87171),
      primaryContainer: const Color(0xFF34D399),
    ),
    cardTheme: CardThemeData( // <-- essa merda aqui q sempre da erro nao esquecer o cardthemedata se faltar o DATA vc [e burro e merece de]
      color: const Color(0xFF1F2937),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
    ),
  );
}