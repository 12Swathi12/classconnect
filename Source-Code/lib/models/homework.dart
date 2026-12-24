/// Represents a homework assignment posted by a teacher.
class Homework {
  /// Creates a [Homework] item.
  const Homework({
    required this.id,
    required this.classId,
    required this.subject,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.createdAt,
    required this.teacherId,
    this.isCompleted = false,
  });

  final String id;
  final String classId;
  final String subject;
  final String title;
  final String description;
  final DateTime dueDate;
  final DateTime createdAt;
  final String teacherId;
  final bool isCompleted;
}
