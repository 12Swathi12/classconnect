import 'package:material_ui/material_ui.dart';

/// Screen for student academic progress and teacher remarks.
class ProgressRemarksScreen extends StatelessWidget {
  /// Creates a [ProgressRemarksScreen].
  const ProgressRemarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Student Progress & Remarks')),
    );
  }
}
