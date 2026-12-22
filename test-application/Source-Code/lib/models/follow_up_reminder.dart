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
}
