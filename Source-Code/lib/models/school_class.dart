/// Represents a school class/section.
class SchoolClass {
  /// Creates a [SchoolClass].
  const SchoolClass({
    required this.id,
    required this.name,
    required this.grade,
    required this.section,
    required this.teacherId,
  });

  final String id;
  final String name;
  final String grade;
  final String section;
  final String teacherId;
}
