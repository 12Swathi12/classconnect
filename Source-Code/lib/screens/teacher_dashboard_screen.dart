import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../models/attendance_record.dart';
import '../state/app_state.dart';
import '../widgets/role_badge.dart';
import '../widgets/summary_stat_card.dart';

/// Dashboard screen for the Teacher role.
class TeacherDashboardScreen extends StatelessWidget {
  /// Creates a [TeacherDashboardScreen].
  const TeacherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final presentCount = state.attendance
        .where((a) => a.status == AttendanceStatus.present)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ClassConnect'),
        actions: const <Widget>[
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: RoleBadge(label: 'Teacher'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text(
            'Welcome, ${SeedData.teacher.name}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text('${SeedData.schoolClass.name} • ${SeedData.teacher.subjectSpecialty}'),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: SummaryStatCard(
                  title: 'Present Today',
                  value: '$presentCount/${state.students.length}',
                  icon: Icons.fact_check_outlined,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SummaryStatCard(
                  title: 'Homework',
                  value: '${state.homework.length}',
                  icon: Icons.menu_book_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: SummaryStatCard(
                  title: 'Notices',
                  value: '${state.notices.length}',
                  icon: Icons.campaign_outlined,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SummaryStatCard(
                  title: 'Messages',
                  value: '${state.messages.length}',
                  icon: Icons.chat_bubble_outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Latest Notices',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ...state.notices.take(2).map(
                (n) => Card(
                  child: ListTile(
                    leading: Icon(
                      n.isPinned ? Icons.push_pin : Icons.campaign_outlined,
                    ),
                    title: Text(n.title),
                    subtitle: Text(n.body),
                  ),
                ),
              ),
          const SizedBox(height: 16),
          Text(
            'Recent Homework',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ...state.homework.take(2).map(
                (hw) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.assignment_outlined),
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
