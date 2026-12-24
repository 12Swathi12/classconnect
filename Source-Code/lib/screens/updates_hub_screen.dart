import 'package:material_ui/material_ui.dart';

import 'homework_screen.dart';
import 'notices_screen.dart';
import 'progress_remarks_screen.dart';

/// Tabbed hub for Homework, Notices, and Progress Remarks.
class UpdatesHubScreen extends StatelessWidget {
  /// Creates an [UpdatesHubScreen].
  const UpdatesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Class Updates'),
          bottom: const TabBar(
            tabs: <Tab>[
              Tab(text: 'Homework'),
              Tab(text: 'Notices'),
              Tab(text: 'Progress'),
            ],
          ),
        ),
        body: const TabBarView(
          children: <Widget>[
            HomeworkScreen(),
            NoticesScreen(),
            ProgressRemarksScreen(),
          ],
        ),
      ),
    );
  }
}
