import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../state/app_state.dart';
import '../widgets/role_badge.dart';
import '../widgets/summary_stat_card.dart';
import 'meeting_requests_screen.dart';
import 'search_history_screen.dart';

/// Dashboard screen for the Parent role.
class ParentDashboardScreen extends StatelessWidget {
  /// Creates a [ParentDashboardScreen].
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final student = SeedData.students.first;
    final parent = SeedData.parents.first;
    final todayAttendance = state.attendanceForStudent(student.id);
    final statusLabel = todayAttendance?.status.name.toUpperCase() ?? 'UNMARKED';

    return Scaffold(
      appBar: AppBar(
        title: const Text('ClassConnect'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Search History',
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const SearchHistoryScreen(),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Request Meeting',
            icon: const Icon(Icons.event_available_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const MeetingRequestsScreen(),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: RoleBadge(label: 'Parent'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text(
            'Hello, ${parent.name}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text('${student.name} • ${SeedData.schoolClass.name} (Roll ${student.rollNumber})'),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: SummaryStatCard(
                  title: "Today's Attendance",
                  value: statusLabel,
                  icon: Icons.fact_check_outlined,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SummaryStatCard(
                  title: 'Pending Tasks',
                  value: '${state.homework.where((h) => !h.isCompleted).length}',
                  icon: Icons.menu_book_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const MeetingRequestsScreen(),
                  ),
                ),
                icon: const Icon(Icons.event_available_outlined),
                label: const Text('Request Meeting'),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SearchHistoryScreen(),
                  ),
                ),
                icon: const Icon(Icons.search),
                label: const Text('Search History'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Latest School Notices',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ...state.notices.take(2).map(
                (n) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.campaign_outlined),
                    title: Text(n.title),
                    subtitle: Text(
                      state.preferredLanguageCode == 'en'
                          ? n.body
                          : '[Demo Translation • ${state.preferredLanguageCode}] ${n.body}',
                    ),
                  ),
                ),
              ),
          const SizedBox(height: 16),
          Text(
            'Upcoming Homework',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ...state.homework.take(2).map(
                (hw) => Card(
                  child: ListTile(
                    leading: Icon(
                      hw.isCompleted
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                    ),
                    title: Text(hw.title),
                    subtitle: Text('${hw.subject} • ${hw.description}'),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
