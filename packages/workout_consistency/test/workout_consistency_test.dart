import 'package:test/test.dart';
import 'package:workout_consistency/workout_consistency.dart';

void main() {
  group('workoutCompletionPercent', () {
    test('keeps the fractional part until the caller rounds it', () {
      final score = workoutCompletionPercent(completed: 2, scheduled: 3);
      expect(score, closeTo(66.6666666667, 1e-9));
    });

    test('returns zero for a missing schedule or nonpositive count', () {
      expect(workoutCompletionPercent(completed: 3, scheduled: 0), 0);
      expect(workoutCompletionPercent(completed: 3, scheduled: -1), 0);
      expect(workoutCompletionPercent(completed: 0, scheduled: 5), 0);
      expect(workoutCompletionPercent(completed: -1, scheduled: 5), 0);
    });

    test('caps completed and exceeded targets at 100', () {
      expect(workoutCompletionPercent(completed: 3, scheduled: 3), 100);
      expect(workoutCompletionPercent(completed: 6, scheduled: 3), 100);
    });
  });

  group('nextWorkoutStreak', () {
    test('starts at one without a previous log or valid streak', () {
      final today = DateTime.utc(2026, 1, 8);
      expect(
        nextWorkoutStreak(workout: today, lastWorkout: null, currentStreak: 0),
        1,
      );
      expect(
        nextWorkoutStreak(workout: today, lastWorkout: today, currentStreak: -1),
        1,
      );
    });

    test('counts multiple sessions on the same date once', () {
      expect(
        nextWorkoutStreak(
          lastWorkout: DateTime(2026, 5, 10, 7),
          workout: DateTime(2026, 5, 10, 22),
          currentStreak: 5,
        ),
        5,
      );
    });

    test('extends the streak across midnight and the new year', () {
      expect(
        nextWorkoutStreak(
          lastWorkout: DateTime.utc(2025, 12, 31, 23, 59),
          workout: DateTime.utc(2026, 1, 1, 0, 1),
          currentStreak: 8,
        ),
        9,
      );
    });

    test('includes leap day when checking consecutive dates', () {
      final march = DateTime.utc(2024, 3, 1);
      expect(
        nextWorkoutStreak(
          lastWorkout: DateTime.utc(2024, 2, 29),
          workout: march,
          currentStreak: 4,
        ),
        5,
      );
      expect(
        nextWorkoutStreak(
          lastWorkout: DateTime.utc(2024, 2, 28),
          workout: march,
          currentStreak: 4,
        ),
        1,
      );
    });

    test('counts local calendar days across a spring clock change', () {
      expect(
        nextWorkoutStreak(
          lastWorkout: DateTime(2026, 3, 8, 18),
          workout: DateTime(2026, 3, 9, 8),
          currentStreak: 2,
        ),
        3,
      );
    });

    test('resets when the next log predates the previous log', () {
      expect(
        nextWorkoutStreak(
          lastWorkout: DateTime.utc(2026, 6, 3),
          workout: DateTime.utc(2026, 6, 2),
          currentStreak: 7,
        ),
        1,
      );
    });
  });
}
