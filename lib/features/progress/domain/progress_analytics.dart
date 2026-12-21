/// Date-aware workout analytics for the Progress screen.
enum ProgressPeriod { week, month, year }

class WorkoutHistoryEntry {
  const WorkoutHistoryEntry({
    required this.date,
    required this.caloriesBurned,
  });

  final DateTime date;
  final int caloriesBurned;
}

class ProgressAnalytics {
  const ProgressAnalytics({
    required this.period,
    required this.workouts,
    required this.caloriesBurned,
    required this.bucketLabels,
    required this.workoutsPerBucket,
  });

  final ProgressPeriod period;
  final int workouts;
  final int caloriesBurned;
  final List<String> bucketLabels;
  final List<int> workoutsPerBucket;

  factory ProgressAnalytics.fromEntries({
    required Iterable<WorkoutHistoryEntry> entries,
    required ProgressPeriod period,
    required DateTime now,
  }) {
    final start = switch (period) {
      ProgressPeriod.week => DateTime(now.year, now.month, now.day)
          .subtract(Duration(days: now.weekday - DateTime.monday)),
      ProgressPeriod.month => DateTime(now.year, now.month),
      ProgressPeriod.year => DateTime(now.year),
    };
    final end = switch (period) {
      ProgressPeriod.week => start.add(const Duration(days: 7)),
      ProgressPeriod.month => DateTime(now.year, now.month + 1),
      ProgressPeriod.year => DateTime(now.year + 1),
    };
    final filtered = entries
        .where((entry) => !entry.date.isBefore(start) && entry.date.isBefore(end))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    final bucketCount = switch (period) {
      ProgressPeriod.week => 7,
      ProgressPeriod.month => 5,
      ProgressPeriod.year => 12,
    };
    final labels = switch (period) {
      ProgressPeriod.week => const ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
      ProgressPeriod.month => const ['W1', 'W2', 'W3', 'W4', 'W5'],
      ProgressPeriod.year => const [
          'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
          'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
        ],
    };
    final buckets = List<int>.filled(bucketCount, 0);
    for (final entry in filtered) {
      final index = switch (period) {
        ProgressPeriod.week => entry.date.weekday - DateTime.monday,
        ProgressPeriod.month => ((entry.date.day - 1) ~/ 7).clamp(0, 4).toInt(),
        ProgressPeriod.year => entry.date.month - 1,
      };
      buckets[index]++;
    }

    return ProgressAnalytics(
      period: period,
      workouts: filtered.length,
      caloriesBurned: filtered.fold(0, (total, entry) => total + entry.caloriesBurned),
      bucketLabels: labels,
      workoutsPerBucket: buckets,
    );
  }
}
