import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/app_shell.dart';

/// Welcome and demonstration role-selection screen.
class WelcomeScreen extends StatelessWidget {
  /// Creates a [WelcomeScreen].
  const WelcomeScreen({super.key});

  void _enterAs(BuildContext context, UserRole role) {
    AppScope.of(context).setRole(role);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const AppShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Icon(Icons.school_rounded, size: 72, color: scheme.primary),
                  const SizedBox(height: 16),
                  Text(
                    'ClassConnect',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'One organised communication hub for teachers and parents — homework, notices, attendance, and messages.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: () => _enterAs(context, UserRole.teacher),
                    icon: const Icon(Icons.person_rounded),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text('Continue as Teacher (Demo)'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => _enterAs(context, UserRole.parent),
                    icon: const Icon(Icons.family_restroom_rounded),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text('Continue as Parent (Demo)'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Uses fictional demo data stored locally in memory.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
