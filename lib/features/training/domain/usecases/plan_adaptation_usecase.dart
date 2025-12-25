import '../../../../core/constants/app_constants.dart';

/// Determines when training plans should be adapted
/// **Feature: adaptive-fitness-coach, Properties 11-14**
/// **Validates: Requirements 6.1, 6.2, 6.3, 6.5**

enum AdaptationTrigger {
  weightChange,
  missedWorkouts,
  goalChange,
  perfectCompletion,
  none,
}

class PlanAdaptationUseCase {
  /// Check if weight change triggers plan regeneration
  /// Property 11: Weight change > 2kg triggers regeneration
  static bool shouldRegenerateForWeightChange(
    double previousWeight, 
    double currentWeight,
  ) {
    final difference = (currentWeight - previousWeight).abs();
    return difference > AppConstants.weightChangeTriggerKg;
  }
  
  /// Check if missed workouts trigger intensity reduction
  /// Property 12: 3+ consecutive missed workouts triggers reduction
  static bool shouldReduceIntensity(int consecutiveMissedWorkouts) {
    return consecutiveMissedWorkouts >= AppConstants.missedWorkoutsTrigger;
  }
  
  /// Check if goal change triggers plan regeneration
  /// Property 13: Any goal change triggers immediate regeneration
  static bool shouldRegenerateForGoalChange(
    String previousGoal, 
    String currentGoal,
  ) {
    return previousGoal != currentGoal;
  }
  
  /// Check if perfect completion triggers intensity increase offer
  /// Property 14: 100% completion for 2 weeks triggers offer
  static bool shouldOfferIntensityIncrease({
    required int completedWorkoutsWeek1,
    required int scheduledWorkoutsWeek1,
    required int completedWorkoutsWeek2,
    required int scheduledWorkoutsWeek2,
  }) {
    if (scheduledWorkoutsWeek1 == 0 || scheduledWorkoutsWeek2 == 0) {
      return false;
    }
    
    final week1Perfect = completedWorkoutsWeek1 >= scheduledWorkoutsWeek1;
    final week2Perfect = completedWorkoutsWeek2 >= scheduledWorkoutsWeek2;
    
    return week1Perfect && week2Perfect;
  }
  
  /// Determine which adaptation trigger applies
  static AdaptationTrigger checkAdaptationTrigger({
    double? previousWeight,
    double? currentWeight,
    String? previousGoal,
    String? currentGoal,
    int? consecutiveMissedWorkouts,
    int? completedWorkoutsWeek1,
    int? scheduledWorkoutsWeek1,
    int? completedWorkoutsWeek2,
    int? scheduledWorkoutsWeek2,
  }) {
    // Check goal change first (highest priority)
    if (previousGoal != null && 
        currentGoal != null && 
        shouldRegenerateForGoalChange(previousGoal, currentGoal)) {
      return AdaptationTrigger.goalChange;
    }
    
    // Check weight change
    if (previousWeight != null && 
        currentWeight != null && 
        shouldRegenerateForWeightChange(previousWeight, currentWeight)) {
      return AdaptationTrigger.weightChange;
    }
    
    // Check missed workouts
    if (consecutiveMissedWorkouts != null && 
        shouldReduceIntensity(consecutiveMissedWorkouts)) {
      return AdaptationTrigger.missedWorkouts;
    }
    
    // Check perfect completion
    if (completedWorkoutsWeek1 != null &&
        scheduledWorkoutsWeek1 != null &&
        completedWorkoutsWeek2 != null &&
        scheduledWorkoutsWeek2 != null &&
        shouldOfferIntensityIncrease(
          completedWorkoutsWeek1: completedWorkoutsWeek1,
          scheduledWorkoutsWeek1: scheduledWorkoutsWeek1,
          completedWorkoutsWeek2: completedWorkoutsWeek2,
          scheduledWorkoutsWeek2: scheduledWorkoutsWeek2,
        )) {
      return AdaptationTrigger.perfectCompletion;
    }
    
    return AdaptationTrigger.none;
  }
}
