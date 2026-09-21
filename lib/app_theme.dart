import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xff111B31);
  static const navySoft = Color(0xff1A2743);
  static const blue = Color(0xff4E8DF7);
  static const amber = Color(0xffF4B942);
  static const mint = Color(0xff46B892);
  static const coral = Color(0xffEF7662);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: blue,
      brightness: Brightness.light,
      surface: const Color(0xffF7F8FC),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme.copyWith(
        primary: navy,
        onPrimary: Colors.white,
        secondary: blue,
        tertiary: amber,
        surface: const Color(0xffF7F8FC),
      ),
      scaffoldBackgroundColor: const Color(0xffF7F8FC),
      fontFamily: 'Arial',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 74,
        backgroundColor: Colors.white,
        indicatorColor: blue.withValues(alpha: 0.14),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: navy),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
