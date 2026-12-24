import 'package:material_ui/material_ui.dart';

import 'state/app_state.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

/// Root widget for the ClassConnect application.
class ClassConnectApp extends StatefulWidget {
  /// Creates [ClassConnectApp].
  const ClassConnectApp({super.key});

  @override
  State<ClassConnectApp> createState() => _ClassConnectAppState();
}

class _ClassConnectAppState extends State<ClassConnectApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _appState,
      child: ListenableBuilder(
        listenable: _appState,
        builder: (context, _) {
          return MaterialApp(
            title: 'ClassConnect',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: _appState.themeMode,
            home: const WelcomeScreen(),
          );
        },
      ),
    );
  }
}
