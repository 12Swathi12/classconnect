/// Attendance status values for a student on a given date.
enum AttendanceStatus { present, absent, late, excused }

/// Daily attendance record for a student.
class AttendanceRecord {
  /// Creates an [AttendanceRecord].
  const AttendanceRecord({
    required this.id,
    required this.studentId,
    required this.classId,
    required this.date,
    required this.status,
    this.note = '',
  });

  final String id;
  final String studentId;
  final String classId;
  final DateTime date;
  final AttendanceStatus status;
  final String note;
}
