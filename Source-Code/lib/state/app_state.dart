import 'package:material_ui/material_ui.dart';

/// Active demonstration user role.
enum UserRole { teacher, parent }

/// Central application state holder for ClassConnect.
class AppState extends ChangeNotifier {
  UserRole _role = UserRole.teacher;
  String _preferredLanguageCode = 'en';
  ThemeMode _themeMode = ThemeMode.system;

  /// Current active demonstration role.
  UserRole get role => _role;

  /// Current preferred language code.
  String get preferredLanguageCode => _preferredLanguageCode;

  /// Current theme mode.
  ThemeMode get themeMode => _themeMode;

  /// Updates the active role.
  void setRole(UserRole role) {
    _role = role;
    notifyListeners();
  }

  /// Updates the preferred language code.
  void setPreferredLanguageCode(String code) {
    _preferredLanguageCode = code;
    notifyListeners();
  }

  /// Updates the active theme mode.
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }
}
