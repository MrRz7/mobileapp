import 'package:adaptive_fitness_coach/features/progress/domain/progress_analytics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProgressAnalytics', () {
    final now = DateTime(2026, 12, 21, 12);

    final entries = [
      WorkoutHistoryEntry(date: DateTime(2026, 12, 21), caloriesBurned: 300),
      WorkoutHistoryEntry(date: DateTime(2026, 12, 20), caloriesBurned: 250),
      WorkoutHistoryEntry(date: DateTime(2026, 12, 15), caloriesBurned: 400),
      WorkoutHistoryEntry(date: DateTime(2026, 11, 30), caloriesBurned: 200),
      WorkoutHistoryEntry(date: DateTime(2026, 1, 1), caloriesBurned: 150),
      WorkoutHistoryEntry(date: DateTime(2025, 12, 31), caloriesBurned: 100),
    ];

    test('week includes Monday through Sunday and excludes the prior week', () {
      final result = ProgressAnalytics.fromEntries(
        entries: entries,
        period: ProgressPeriod.week,
        now: now,
      );

      expect(result.workouts, 2);
      expect(result.caloriesBurned, 550);
      expect(result.workoutsPerBucket[6], 1);
      expect(result.workoutsPerBucket[0], 1);
    });

    test('month includes the first day and excludes the next month', () {
      final result = ProgressAnalytics.fromEntries(
        entries: entries,
        period: ProgressPeriod.month,
        now: now,
      );

      expect(result.workouts, 3);
      expect(result.caloriesBurned, 950);
      expect(result.workoutsPerBucket.length, 5);
    });

    test('year includes January 1 and excludes the next year', () {
      final result = ProgressAnalytics.fromEntries(
        entries: entries,
        period: ProgressPeriod.year,
        now: now,
      );

      expect(result.workouts, 5);
      expect(result.caloriesBurned, 1300);
      expect(result.workoutsPerBucket[0], 1);
      expect(result.workoutsPerBucket[11], 3);
    });

    test('returns zero totals and empty buckets when there is no activity', () {
      final result = ProgressAnalytics.fromEntries(
        entries: const [],
        period: ProgressPeriod.month,
        now: now,
      );

      expect(result.workouts, 0);
      expect(result.caloriesBurned, 0);
      expect(result.workoutsPerBucket, everyElement(0));
    });
  });
}
