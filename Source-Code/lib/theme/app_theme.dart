import 'package:material_ui/material_ui.dart';

/// Material 3 light and dark theme definitions for ClassConnect.
class AppTheme {
  AppTheme._();

  static const Color _seedColor = Color(0xFF1E5AA8);
  static const Color _accentColor = Color(0xFFE07A2F);

  /// Light theme configuration.
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      secondary: _accentColor,
      brightness: Brightness.light,
    ),
  );

  /// Dark theme configuration.
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      secondary: _accentColor,
      brightness: Brightness.dark,
    ),
  );
}
