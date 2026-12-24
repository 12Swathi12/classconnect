/// Sender role in a teacher-parent message thread.
enum MessageSenderRole { teacher, parent }

/// Represents a message in a teacher-parent conversation.
class Message {
  /// Creates a [Message].
  const Message({
    required this.id,
    required this.threadId,
    required this.senderId,
    required this.senderRole,
    required this.recipientId,
    required this.body,
    required this.createdAt,
    this.isRead = false,
  });

  final String id;
  final String threadId;
  final String senderId;
  final MessageSenderRole senderRole;
  final String recipientId;
  final String body;
  final DateTime createdAt;
  final bool isRead;
}
