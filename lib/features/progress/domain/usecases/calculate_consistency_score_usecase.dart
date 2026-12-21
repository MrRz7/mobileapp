import 'package:workout_consistency/workout_consistency.dart';

/// Calculates workout consistency score
/// **Feature: adaptive-fitness-coach, Property 20**
/// **Validates: Requirements 8.3**
class CalculateConsistencyScoreUseCase {
  /// Calculate consistency score: (completed / scheduled) × 100
  /// Property 20: Score bounded between 0 and 100
  static double calculate(int completedWorkouts, int scheduledWorkouts) {
    return workoutCompletionPercent(
      completed: completedWorkouts,
      scheduled: scheduledWorkouts,
    );
  }

  /// Round score to one decimal place
  static double calculateRounded(int completedWorkouts, int scheduledWorkouts) {
    final score = calculate(completedWorkouts, scheduledWorkouts);
    return (score * 10).round() / 10;
  }
}
