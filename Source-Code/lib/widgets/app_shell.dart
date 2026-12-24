import 'package:material_ui/material_ui.dart';

/// Shared 5-tab navigation shell for Teacher and Parent views.
class AppShell extends StatelessWidget {
  /// Creates an [AppShell].
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: child);
  }
}
