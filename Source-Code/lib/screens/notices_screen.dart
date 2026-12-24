import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/empty_state_card.dart';

/// Screen for viewing and posting school notices.
class NoticesScreen extends StatelessWidget {
  /// Creates a [NoticesScreen].
  const NoticesScreen({super.key});

  Future<void> _showAddDialog(BuildContext context) async {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    final state = AppScope.of(context);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Post Notice'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Notice title'),
            ),
            TextField(
              controller: bodyCtrl,
              decoration: const InputDecoration(labelText: 'Message'),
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
              if (titleCtrl.text.trim().isNotEmpty) {
                state.addNotice(
                  title: titleCtrl.text.trim(),
                  body: bodyCtrl.text.trim(),
                  category: 'General',
                  isPinned: true,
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
    final items = state.notices;

    return Scaffold(
      body: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: EmptyStateCard(message: 'No school notices yet.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final notice = items[index];
                final body = state.preferredLanguageCode == 'en'
                    ? notice.body
                    : '[Demo Translation • ${state.preferredLanguageCode}] ${notice.body}';
                return Card(
                  child: ListTile(
                    leading: Icon(
                      notice.isPinned ? Icons.push_pin : Icons.campaign_outlined,
                    ),
                    title: Text(
                      notice.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('${notice.category} • $body'),
                  ),
                );
              },
            ),
      floatingActionButton: state.isTeacher
          ? FloatingActionButton.extended(
              heroTag: 'notice_fab',
              onPressed: () => _showAddDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Post'),
            )
          : null,
    );
  }
}
