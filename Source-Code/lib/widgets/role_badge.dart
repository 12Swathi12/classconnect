import 'package:material_ui/material_ui.dart';

/// Displays a badge indicating the active Teacher or Parent role.
class RoleBadge extends StatelessWidget {
  /// Creates a [RoleBadge].
  const RoleBadge({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Chip(
      label: Text(
        label,
        style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w600),
      ),
      backgroundColor: scheme.primaryContainer,
      side: BorderSide.none,
    );
  }
}
