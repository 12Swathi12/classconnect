import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../widgets/empty_state_card.dart';

/// Screen for searching across communication history.
class SearchHistoryScreen extends StatefulWidget {
  /// Creates a [SearchHistoryScreen].
  const SearchHistoryScreen({super.key});

  @override
  State<SearchHistoryScreen> createState() => _SearchHistoryScreenState();
}

class _SearchHistoryScreenState extends State<SearchHistoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final q = _query.trim().toLowerCase();

    final results = <Map<String, String>>[
      for (final hw in state.homework)
        if (q.isEmpty ||
            hw.title.toLowerCase().contains(q) ||
            hw.description.toLowerCase().contains(q) ||
            hw.subject.toLowerCase().contains(q))
          <String, String>{'type': 'Homework', 'title': hw.title, 'body': hw.description},
      for (final n in state.notices)
        if (q.isEmpty ||
            n.title.toLowerCase().contains(q) ||
            n.body.toLowerCase().contains(q))
          <String, String>{'type': 'Notice', 'title': n.title, 'body': n.body},
      for (final r in state.remarks)
        if (q.isEmpty ||
            r.subject.toLowerCase().contains(q) ||
            r.remark.toLowerCase().contains(q))
          <String, String>{'type': 'Remark', 'title': '${r.subject} (${r.scoreOrGrade})', 'body': r.remark},
      for (final m in state.messages)
        if (q.isEmpty || m.body.toLowerCase().contains(q))
          <String, String>{'type': 'Message', 'title': m.senderRole.name.toUpperCase(), 'body': m.body},
      for (final mr in state.meetings)
        if (q.isEmpty ||
            mr.topic.toLowerCase().contains(q) ||
            mr.notes.toLowerCase().contains(q))
          <String, String>{'type': 'Meeting', 'title': mr.topic, 'body': mr.notes},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Search History')),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search homework, notices, remarks, messages...',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: EmptyStateCard(message: 'No matching items found.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final item = results[index];
                      return Card(
                        child: ListTile(
                          leading: Chip(label: Text(item['type'] ?? '')),
                          title: Text(item['title'] ?? ''),
                          subtitle: Text(item['body'] ?? ''),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
