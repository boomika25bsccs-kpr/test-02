enum ConversationChannel { inPerson, video, message, email, event }

class ConversationNote {
  const ConversationNote({
    required this.id,
    required this.contactId,
    required this.title,
    this.summary = '',
    this.channel = ConversationChannel.inPerson,
    required this.occurredAt,
    required this.createdAt,
  });

  final String id;
  final String contactId;
  final String title;
  final String summary;
  final ConversationChannel channel;
  final DateTime occurredAt;
  final DateTime createdAt;
}
