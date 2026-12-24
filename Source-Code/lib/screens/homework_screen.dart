import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/empty_state_card.dart';

/// Screen for viewing and posting homework assignments.
class HomeworkScreen extends StatelessWidget {
  /// Creates a [HomeworkScreen].
  const HomeworkScreen({super.key});

  Future<void> _showAddDialog(BuildContext context) async {
    final subjectCtrl = TextEditingController();
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final state = AppScope.of(context);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Homework'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: subjectCtrl,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 2,
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (titleCtrl.text.trim().isNotEmpty) {
                state.addHomework(
                  subject: subjectCtrl.text.trim().isEmpty
                      ? 'General'
                      : subjectCtrl.text.trim(),
                  title: titleCtrl.text.trim(),
                  description: descCtrl.text.trim(),
                  dueDate: DateTime.now().add(const Duration(days: 2)),
                );
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Post'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.homework;

    return Scaffold(
      body: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: EmptyStateCard(message: 'No homework posted yet.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final hw = items[index];
                final text = state.preferredLanguageCode == 'en'
                    ? hw.description
                    : '[Demo Translation • ${state.preferredLanguageCode}] ${hw.description}';
                return Card(
                  child: CheckboxListTile(
                    value: hw.isCompleted,
                    onChanged: (_) => state.toggleHomework(hw.id),
                    title: Text(
                      hw.title,
                      style: TextStyle(
                        decoration: hw.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text('${hw.subject} • $text'),
                  ),
                );
              },
            ),
      floatingActionButton: state.isTeacher
          ? FloatingActionButton.extended(
              heroTag: 'hw_fab',
              onPressed: () => _showAddDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            )
          : null,
    );
  }
}
