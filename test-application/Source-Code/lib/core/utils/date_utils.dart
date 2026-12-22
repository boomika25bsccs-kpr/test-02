class NetworkDateUtils {
  const NetworkDateUtils._();

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool isOverdue(DateTime dueDate, {DateTime? now}) {
    final today = now ?? DateTime.now();
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    final current = DateTime(today.year, today.month, today.day);
    return due.isBefore(current);
  }
}
