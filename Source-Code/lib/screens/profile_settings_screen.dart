import 'package:material_ui/material_ui.dart';

import '../data/seed_data.dart';
import '../state/app_state.dart';
import 'meeting_requests_screen.dart';
import 'search_history_screen.dart';
import 'welcome_screen.dart';

/// Screen for user profile, theme mode, and app settings.
class ProfileSettingsScreen extends StatelessWidget {
  /// Creates a [ProfileSettingsScreen].
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(
                state.isTeacher ? SeedData.teacher.name : SeedData.parents.first.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                state.isTeacher
                    ? 'Teacher • ${SeedData.schoolClass.name}'
                    : 'Parent • ${SeedData.students.first.name}',
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Demo Role', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<UserRole>(
            segments: const <ButtonSegment<UserRole>>[
              ButtonSegment(value: UserRole.teacher, label: Text('Teacher')),
              ButtonSegment(value: UserRole.parent, label: Text('Parent')),
            ],
            selected: <UserRole>{state.role},
            onSelectionChanged: (sel) => state.setRole(sel.first),
          ),
          const SizedBox(height: 20),
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const <ButtonSegment<ThemeMode>>[
              ButtonSegment(value: ThemeMode.system, label: Text('System')),
              ButtonSegment(value: ThemeMode.light, label: Text('Light')),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
            ],
            selected: <ThemeMode>{state.themeMode},
            onSelectionChanged: (sel) => state.setThemeMode(sel.first),
          ),
          const SizedBox(height: 20),
          Text('Preferred Language (Demo Translation)', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: SeedData.languages.map((lang) {
              return ChoiceChip(
                label: Text('${lang.displayName} (${lang.nativeName})'),
                selected: state.preferredLanguageCode == lang.code,
                onSelected: (_) => state.setPreferredLanguageCode(lang.code),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('More Tools', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_available_outlined),
              title: const Text('Meeting Requests'),
              subtitle: const Text('Request, approve, or reschedule meetings'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const MeetingRequestsScreen(),
                ),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.search),
              title: const Text('Search History'),
              subtitle: const Text('Search homework, notices, remarks, and messages'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SearchHistoryScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
                (_) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
