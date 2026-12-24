/// Represents a student record (fictional demo data only).
class Student {
  /// Creates a [Student].
  const Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.classId,
    required this.parentId,
    required this.avatarInitials,
  });

  final String id;
  final String name;
  final String rollNumber;
  final String classId;
  final String parentId;
  final String avatarInitials;
}
