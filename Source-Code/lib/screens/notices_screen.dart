import 'package:material_ui/material_ui.dart';

/// Screen for viewing and posting school notices.
class NoticesScreen extends StatelessWidget {
  /// Creates a [NoticesScreen].
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('School Notices')),
    );
  }
}
