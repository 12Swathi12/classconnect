/// Represents a parent user profile.
class Parent {
  /// Creates a [Parent].
  const Parent({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.preferredLanguageCode,
    required this.studentIds,
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final String preferredLanguageCode;
  final List<String> studentIds;
}
