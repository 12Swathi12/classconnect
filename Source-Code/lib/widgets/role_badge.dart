import 'package:material_ui/material_ui.dart';

/// Displays a badge indicating the active Teacher or Parent role.
class RoleBadge extends StatelessWidget {
  /// Creates a [RoleBadge].
  const RoleBadge({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(label));
  }
}
