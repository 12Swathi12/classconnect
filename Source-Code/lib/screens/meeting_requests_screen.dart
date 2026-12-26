import 'package:material_ui/material_ui.dart';

import '../models/meeting_request.dart';
import '../state/app_state.dart';
import '../widgets/empty_state_card.dart';

/// Screen for requesting and managing parent-teacher meetings.
class MeetingRequestsScreen extends StatelessWidget {
  /// Creates a [MeetingRequestsScreen].
  const MeetingRequestsScreen({super.key});

  Future<void> _showRequestDialog(BuildContext context) async {
    final topicCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    final state = AppScope.of(context);

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Request Meeting'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextField(
              controller: topicCtrl,
              decoration: const InputDecoration(labelText: 'Topic'),
            ),
            TextField(
              controller: notesCtrl,
              decoration: const InputDecoration(labelText: 'Preferred time / notes'),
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
              if (topicCtrl.text.trim().isNotEmpty) {
                state.addMeetingRequest(
                  topic: topicCtrl.text.trim(),
                  requestedDateTime: DateTime.now().add(const Duration(days: 3)),
                  notes: notesCtrl.text.trim(),
                );
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.meetings;

    return Scaffold(
      appBar: AppBar(title: const Text('Meeting Requests')),
      body: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: EmptyStateCard(message: 'No meeting requests yet.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final m = items[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                m.topic,
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                            Chip(label: Text(m.status.name.toUpperCase())),
                          ],
                        ),
                        if (m.notes.isNotEmpty) ...<Widget>[
                          const SizedBox(height: 4),
                          Text(m.notes),
                        ],
                        if (state.isTeacher) ...<Widget>[
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            children: <Widget>[
                              FilledButton.tonal(
                                onPressed: () => state.updateMeetingStatus(
                                  m.id,
                                  MeetingRequestStatus.approved,
                                ),
                                child: const Text('Approve'),
                              ),
                              OutlinedButton(
                                onPressed: () => state.updateMeetingStatus(
                                  m.id,
                                  MeetingRequestStatus.rescheduled,
                                ),
                                child: const Text('Reschedule'),
                              ),
                              TextButton(
                                onPressed: () => state.updateMeetingStatus(
                                  m.id,
                                  MeetingRequestStatus.declined,
                                ),
                                child: const Text('Decline'),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: state.isTeacher
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _showRequestDialog(context),
              icon: const Icon(Icons.event_available),
              label: const Text('Request'),
            ),
    );
  }
}
