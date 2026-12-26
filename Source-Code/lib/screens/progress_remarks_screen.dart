import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/empty_state_card.dart';

/// Screen for student academic progress and teacher remarks.
class ProgressRemarksScreen extends StatelessWidget {
  /// Creates a [ProgressRemarksScreen].
  const ProgressRemarksScreen({super.key});

  Future<void> _showAddDialog(BuildContext context) async {
    final subjectCtrl = TextEditingController();
    final gradeCtrl = TextEditingController();
    final remarkCtrl = TextEditingController();
    final state = AppScope.of(context);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Progress Remark'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: subjectCtrl,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            TextField(
              controller: gradeCtrl,
              decoration: const InputDecoration(labelText: 'Grade / Score (e.g. A)'),
            ),
            TextField(
              controller: remarkCtrl,
              decoration: const InputDecoration(labelText: 'Remark'),
              maxLines: 3,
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
              if (remarkCtrl.text.trim().isNotEmpty) {
                state.addRemark(
                  studentId: state.students.first.id,
                  subject: subjectCtrl.text.trim().isEmpty
                      ? 'General'
                      : subjectCtrl.text.trim(),
                  scoreOrGrade: gradeCtrl.text.trim().isEmpty
                      ? 'B+'
                      : gradeCtrl.text.trim(),
                  remark: remarkCtrl.text.trim(),
                );
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.remarks;

    return Scaffold(
      body: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: EmptyStateCard(message: 'No progress remarks recorded yet.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final r = items[index];
                final remarkText = state.preferredLanguageCode == 'en'
                    ? r.remark
                    : '[Demo Translation • ${state.preferredLanguageCode}] ${r.remark}';
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(r.scoreOrGrade)),
                    title: Text(r.subject),
                    subtitle: Text(remarkText),
                  ),
                );
              },
            ),
      floatingActionButton: state.isTeacher
          ? FloatingActionButton.extended(
              heroTag: 'remark_fab',
              onPressed: () => _showAddDialog(context),
              icon: const Icon(Icons.add_comment_outlined),
              label: const Text('Remark'),
            )
          : null,
    );
  }
}
