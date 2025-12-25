/// Calculates workout consistency score
/// **Feature: adaptive-fitness-coach, Property 20**
/// **Validates: Requirements 8.3**
class CalculateConsistencyScoreUseCase {
  /// Calculate consistency score: (completed / scheduled) × 100
  /// Property 20: Score bounded between 0 and 100
  static double calculate(int completedWorkouts, int scheduledWorkouts) {
    if (scheduledWorkouts <= 0) {
      return 0.0;
    }
    
    final score = (completedWorkouts / scheduledWorkouts) * 100;
    
    // Bound between 0 and 100
    if (score < 0) return 0.0;
    if (score > 100) return 100.0;
    
    return score;
  }
  
  /// Round score to one decimal place
  static double calculateRounded(int completedWorkouts, int scheduledWorkouts) {
    final score = calculate(completedWorkouts, scheduledWorkouts);
    return (score * 10).round() / 10;
  }
}
