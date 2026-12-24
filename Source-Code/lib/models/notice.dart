/// Represents a school-wide or class-specific announcement.
class Notice {
  /// Creates a [Notice].
  const Notice({
    required this.id,
    required this.classId,
    required this.title,
    required this.body,
    required this.category,
    required this.isPinned,
    required this.createdAt,
    required this.authorId,
  });

  final String id;
  final String classId;
  final String title;
  final String body;
  final String category;
  final bool isPinned;
  final DateTime createdAt;
  final String authorId;
}
