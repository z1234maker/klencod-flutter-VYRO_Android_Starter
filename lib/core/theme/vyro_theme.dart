import 'package:flutter/material.dart';

class VyroColors {
  static const black = Color(0xFF050505);
  static const surface = Color(0xFF151518);
  static const graphite = Color(0xFF44444A);
  static const silver = Color(0xFFD1D1D6);
  static const white = Color(0xFFFFFFFF);
  static const muted = Color(0xFF92929A);
}

class VyroTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: VyroColors.black,
    colorScheme: const ColorScheme.dark(
      primary: VyroColors.silver,
      secondary: VyroColors.white,
      surface: VyroColors.surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: VyroColors.black,
      foregroundColor: VyroColors.white,
      elevation: 0,
      centerTitle: false,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: VyroColors.black,
      indicatorColor: VyroColors.graphite.withValues(alpha: .55),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),
    ),
    cardTheme: CardThemeData(
      color: VyroColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: VyroColors.surface,
      hintStyle: const TextStyle(color: VyroColors.muted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
    useMaterial3: true,
    fontFamily: 'Montserrat',
  );
}
