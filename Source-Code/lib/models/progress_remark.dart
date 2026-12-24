/// Represents a teacher's academic or behavioral progress remark for a student.
class ProgressRemark {
  /// Creates a [ProgressRemark].
  const ProgressRemark({
    required this.id,
    required this.studentId,
    required this.classId,
    required this.subject,
    required this.scoreOrGrade,
    required this.remark,
    required this.createdAt,
    required this.teacherId,
  });

  final String id;
  final String studentId;
  final String classId;
  final String subject;
  final String scoreOrGrade;
  final String remark;
  final DateTime createdAt;
  final String teacherId;
}
