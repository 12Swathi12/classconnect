/// Status of a parent-teacher meeting request.
enum MeetingRequestStatus { pending, approved, declined, rescheduled }

/// Represents a meeting request between a parent and a teacher.
class MeetingRequest {
  /// Creates a [MeetingRequest].
  const MeetingRequest({
    required this.id,
    required this.parentId,
    required this.teacherId,
    required this.studentId,
    required this.requestedDateTime,
    required this.topic,
    required this.status,
    this.notes = '',
  });

  final String id;
  final String parentId;
  final String teacherId;
  final String studentId;
  final DateTime requestedDateTime;
  final String topic;
  final MeetingRequestStatus status;
  final String notes;
}
