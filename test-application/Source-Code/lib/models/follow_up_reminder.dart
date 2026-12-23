class FollowUpReminder {
  const FollowUpReminder({
    required this.id,
    required this.contactId,
    required this.title,
    this.note = '',
    required this.dueDate,
    this.isCompleted = false,
    this.completedAt,
    required this.createdAt,
  });

  final String id;
  final String contactId;
  final String title;
  final String note;
  final DateTime dueDate;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime createdAt;

  FollowUpReminder copyWith({
    String? id,
    String? contactId,
    String? title,
    String? note,
    DateTime? dueDate,
    bool? isCompleted,
    DateTime? completedAt,
    bool clearCompletedAt = false,
    DateTime? createdAt,
  }) {
    return FollowUpReminder(
      id: id ?? this.id,
      contactId: contactId ?? this.contactId,
      title: title ?? this.title,
      note: note ?? this.note,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt:
          clearCompletedAt ? null : (completedAt ?? this.completedAt),
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'contactId': contactId,
        'title': title,
        'note': note,
        'dueDate': dueDate.toIso8601String(),
        'isCompleted': isCompleted,
        'completedAt': completedAt?.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory FollowUpReminder.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    final completedRaw = json['completedAt'] as String?;
    return FollowUpReminder(
      id: json['id'] as String? ?? '',
      contactId: json['contactId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      note: json['note'] as String? ?? '',
      dueDate: DateTime.tryParse(json['dueDate'] as String? ?? '') ?? now,
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: completedRaw != null && completedRaw.isNotEmpty
          ? DateTime.tryParse(completedRaw)
          : null,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? now,
    );
  }
}
