enum ConversationChannel {
  inPerson,
  video,
  message,
  email,
  event;

  String get label => switch (this) {
        ConversationChannel.inPerson => 'In person',
        ConversationChannel.video => 'Video call',
        ConversationChannel.message => 'Message',
        ConversationChannel.email => 'Email',
        ConversationChannel.event => 'Event',
      };

  static ConversationChannel fromName(String? value) {
    return ConversationChannel.values.firstWhere(
      (channel) => channel.name == value,
      orElse: () => ConversationChannel.inPerson,
    );
  }
}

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

  ConversationNote copyWith({
    String? id,
    String? contactId,
    String? title,
    String? summary,
    ConversationChannel? channel,
    DateTime? occurredAt,
    DateTime? createdAt,
  }) {
    return ConversationNote(
      id: id ?? this.id,
      contactId: contactId ?? this.contactId,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      channel: channel ?? this.channel,
      occurredAt: occurredAt ?? this.occurredAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'contactId': contactId,
        'title': title,
        'summary': summary,
        'channel': channel.name,
        'occurredAt': occurredAt.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory ConversationNote.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    return ConversationNote(
      id: json['id'] as String? ?? '',
      contactId: json['contactId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      channel: ConversationChannel.fromName(json['channel'] as String?),
      occurredAt: DateTime.tryParse(json['occurredAt'] as String? ?? '') ?? now,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? now,
    );
  }
}
