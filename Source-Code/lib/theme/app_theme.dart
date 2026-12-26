import 'package:material_ui/material_ui.dart';

/// Material 3 light and dark theme definitions for ClassConnect.
class AppTheme {
  AppTheme._();

  static const Color primaryBlue = Color(0xFF1D4ED8);
  static const Color secondaryLightBlue = Color(0xFF38BDF8);
  static const Color accentYellow = Color(0xFFFACC15);
  static const Color lightBackground = Color(0xFFF4F7FB);
  static const Color darkNavy = Color(0xFF0F172A);

  /// Light theme configuration.
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: lightBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: primaryBlue,
      secondary: secondaryLightBlue,
      tertiary: accentYellow,
      brightness: Brightness.light,
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: darkNavy,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );

  /// Dark theme configuration.
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: darkNavy,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: const Color(0xFF60A5FA),
      secondary: secondaryLightBlue,
      tertiary: accentYellow,
      brightness: Brightness.dark,
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      color: const Color(0xFF1E293B),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1E293B),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
