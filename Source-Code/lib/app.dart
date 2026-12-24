import 'package:material_ui/material_ui.dart';

import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

/// Root widget for the ClassConnect application.
class ClassConnectApp extends StatelessWidget {
  /// Creates [ClassConnectApp].
  const ClassConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ClassConnect',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const WelcomeScreen(),
    );
  }
}
