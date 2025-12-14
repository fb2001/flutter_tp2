
import 'package:flutter/material.dart';

class AppTheme {
  // Palette bordeaux et couleurs complémentaires
  static const Color bordeaux = Color(0xFF7B1B1B);
  static const Color darkBordeaux = Color(0xFF4E0E0E);
  static const Color rose = Color(0xFFB84B4B);
  static const Color cream = Color(0xFFF6ECEC);
  static const Color gold = Color(0xFFFFC857);
  static const Color navy = Color(0xFF062D4F);

  // Ajouté : alias utilisé ailleurs (ex: QuizzPage)
  static const Color seedColor = bordeaux;

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: bordeaux,
      onPrimary: Colors.white,
      secondary: rose,
      onSecondary: Colors.white,
      background: cream,
      onBackground: Colors.black87,
      surface: Colors.white,
      onSurface: Colors.black87,
      error: Colors.redAccent,
      onError: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBordeaux,
      foregroundColor: Colors.white,
      elevation: 3,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: bordeaux,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 8,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: rose,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
    ),
    scaffoldBackgroundColor: cream,
    shadowColor: navy.withOpacity(0.25),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
