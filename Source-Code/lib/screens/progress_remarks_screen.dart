import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/empty_state_card.dart';

/// Screen for student academic progress and teacher remarks.
class ProgressRemarksScreen extends StatelessWidget {
  /// Creates a [ProgressRemarksScreen].
  const ProgressRemarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.remarks;

    return items.isEmpty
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
          );
  }
}
