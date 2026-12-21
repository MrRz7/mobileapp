import 'package:workout_consistency/workout_consistency.dart';

void main() {
  final sessions = [
    DateTime.utc(2026, 1, 31, 18),
    DateTime.utc(2026, 2, 1, 9),
    DateTime.utc(2026, 2, 1, 17),
  ];

  DateTime? previous;
  var streak = 0;
  for (final session in sessions) {
    streak = nextWorkoutStreak(
      workout: session,
      lastWorkout: previous,
      currentStreak: streak,
    );
    previous = session;
  }

  final percent = workoutCompletionPercent(
    completed: sessions.length,
    scheduled: 4,
  );

  print('${percent.toStringAsFixed(1)}% complete'); // 75.0% complete
  print('$streak consecutive days'); // 2 consecutive days
}
