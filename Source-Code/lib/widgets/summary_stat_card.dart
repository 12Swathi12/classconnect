import 'package:material_ui/material_ui.dart';

/// Displays a compact summary metric card on dashboards.
class SummaryStatCard extends StatelessWidget {
  /// Creates a [SummaryStatCard].
  const SummaryStatCard({
    required this.title,
    required this.value,
    super.key,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(value),
      ),
    );
  }
}
