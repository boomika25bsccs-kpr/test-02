import '../../widgets/health_indicator.dart';

class NetworkDateUtils {
  const NetworkDateUtils._();

  static const List<String> _months = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static DateTime dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool isOverdue(DateTime dueDate, {DateTime? now}) {
    final current = dateOnly(now ?? DateTime.now());
    return dateOnly(dueDate).isBefore(current);
  }

  static bool isDueToday(DateTime dueDate, {DateTime? now}) {
    final current = dateOnly(now ?? DateTime.now());
    return isSameDay(dateOnly(dueDate), current);
  }

  static bool isUpcoming(DateTime dueDate, {DateTime? now}) {
    final current = dateOnly(now ?? DateTime.now());
    return dateOnly(dueDate).isAfter(current);
  }

  static int daysFromToday(DateTime target, {DateTime? now}) {
    final current = dateOnly(now ?? DateTime.now());
    return dateOnly(target).difference(current).inDays;
  }

  static String formatShortDate(DateTime date) {
    final month = _months[date.month - 1];
    return '$month ${date.day}, ${date.year}';
  }

  static String formatDueLabel(DateTime dueDate, {DateTime? now}) {
    final delta = daysFromToday(dueDate, now: now);
    if (delta == 0) return 'Today';
    if (delta == 1) return 'Tomorrow';
    if (delta == -1) return '1d overdue';
    if (delta < -1) return '${delta.abs()}d overdue';
    if (delta < 14) return 'In ${delta}d';
    return formatShortDate(dueDate);
  }

  static String relativeTime(DateTime date, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(date);
    if (diff.inDays < 0) return formatDueLabel(date, now: current);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${diff.inDays ~/ 7}w ago';
    return formatShortDate(date);
  }

  static RelationshipHealth relationshipHealth({
    required DateTime? lastContactedAt,
    required DateTime metDate,
    required int cadenceDays,
    DateTime? now,
  }) {
    final reference = lastContactedAt ?? metDate;
    final current = dateOnly(now ?? DateTime.now());
    final elapsedDays = current.difference(dateOnly(reference)).inDays;
    final safeCadence = cadenceDays <= 0 ? 30 : cadenceDays;
    if (elapsedDays > safeCadence) return RelationshipHealth.overdue;
    if (elapsedDays >= (safeCadence * 0.75).round()) {
      return RelationshipHealth.dueSoon;
    }
    return RelationshipHealth.fresh;
  }
}
