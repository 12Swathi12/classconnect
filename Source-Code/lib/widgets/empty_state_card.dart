import 'package:material_ui/material_ui.dart';

/// Displays a placeholder card when no items are available.
class EmptyStateCard extends StatelessWidget {
  /// Creates an [EmptyStateCard].
  const EmptyStateCard({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(message),
      ),
    );
  }
}
