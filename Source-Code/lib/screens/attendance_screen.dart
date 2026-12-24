import 'package:material_ui/material_ui.dart';

import '../models/attendance_record.dart';
import '../state/app_state.dart';
import '../widgets/role_badge.dart';

/// Screen for marking and viewing student attendance.
class AttendanceScreen extends StatelessWidget {
  /// Creates an [AttendanceScreen].
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final students = state.isTeacher ? state.students : <dynamic>[state.students.first];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: RoleBadge(label: state.isTeacher ? 'Mark Daily' : 'Child View'),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = state.isTeacher ? state.students[index] : state.students.first;
          final record = state.attendanceForStudent(student.id);
          final status = record?.status ?? AttendanceStatus.present;

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      CircleAvatar(child: Text(student.avatarInitials)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              student.name,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text('Roll ${student.rollNumber} • ${status.name.toUpperCase()}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (state.isTeacher) ...<Widget>[
                    const SizedBox(height: 10),
                    SegmentedButton<AttendanceStatus>(
                      segments: const <ButtonSegment<AttendanceStatus>>[
                        ButtonSegment(value: AttendanceStatus.present, label: Text('Present')),
                        ButtonSegment(value: AttendanceStatus.absent, label: Text('Absent')),
                        ButtonSegment(value: AttendanceStatus.late, label: Text('Late')),
                      ],
                      selected: <AttendanceStatus>{status},
                      onSelectionChanged: (sel) {
                        state.setAttendanceStatus(student.id, sel.first);
                      },
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
