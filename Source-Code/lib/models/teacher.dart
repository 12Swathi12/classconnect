/// Represents a teacher user profile.
class Teacher {
  /// Creates a [Teacher].
  const Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.subjectSpecialty,
    required this.assignedClassIds,
  });

  final String id;
  final String name;
  final String email;
  final String subjectSpecialty;
  final List<String> assignedClassIds;
}
