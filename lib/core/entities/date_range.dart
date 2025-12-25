import 'package:equatable/equatable.dart';

/// Value object representing a date range
class DateRange extends Equatable {
  final DateTime start;
  final DateTime end;
  
  const DateRange({
    required this.start,
    required this.end,
  });
  
  /// Creates a date range for the current week (Monday to Sunday)
  factory DateRange.currentWeek() {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));
    final sunday = monday.add(const Duration(days: 6));
    return DateRange(
      start: DateTime(monday.year, monday.month, monday.day),
      end: DateTime(sunday.year, sunday.month, sunday.day, 23, 59, 59),
    );
  }
  
  /// Creates a date range for the current month
  factory DateRange.currentMonth() {
    final now = DateTime.now();
    final firstDay = DateTime(now.year, now.month, 1);
    final lastDay = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
    return DateRange(start: firstDay, end: lastDay);
  }
  
  /// Creates a date range for the last N days
  factory DateRange.lastDays(int days) {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: days - 1));
    return DateRange(
      start: DateTime(start.year, start.month, start.day),
      end: DateTime(now.year, now.month, now.day, 23, 59, 59),
    );
  }
  
  /// Creates a date range for the last N weeks
  factory DateRange.lastWeeks(int weeks) {
    return DateRange.lastDays(weeks * 7);
  }
  
  /// Number of days in the range (inclusive)
  int get dayCount => end.difference(start).inDays + 1;
  
  /// Check if a date falls within this range
  bool contains(DateTime date) {
    return !date.isBefore(start) && !date.isAfter(end);
  }
  
  @override
  List<Object?> get props => [start, end];
}
