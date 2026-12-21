import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../profile/domain/entities/user_profile.dart';
import '../entities/workout_plan.dart';
import '../entities/workout_day.dart';
import '../entities/workout_session.dart';
import '../entities/exercise.dart';
import '../repositories/workout_plan_repository.dart';

/// Generates a personalized weekly training plan
/// **Feature: adaptive-fitness-coach, Properties 7-10**
/// **Validates: Requirements 5.1, 5.2, 5.3, 5.4, 5.5, 5.6**
class GenerateTrainingPlanUseCase {
  final WorkoutPlanRepository repository;
  
  GenerateTrainingPlanUseCase(this.repository);
  
  Future<Either<Failure, WorkoutPlan>> call(String userId, UserProfile profile) async {
    try {
      final plan = generatePlan(userId, profile);
      return await repository.savePlan(plan);
    } catch (e) {
      return Left(DomainFailure.generationFailed(e.toString()));
    }
  }
  
  /// Generate plan without saving (for testing)
  static WorkoutPlan generatePlan(String userId, UserProfile profile) {
    final workoutDays = _determineWorkoutDays(profile.activityLevel);
    final workoutType = _determineWorkoutType(profile.fitnessGoal);
    final duration = _determineDuration(profile.activityLevel);
    
    final schedule = _createWeeklySchedule(
      workoutDays: workoutDays,
      workoutType: workoutType,
      duration: duration,
      goal: profile.fitnessGoal,
    );
    
    return WorkoutPlan(
      id: const Uuid().v4(),
      userId: userId,
      weeklySchedule: schedule,
      generatedAt: DateTime.now(),
      expiresAt: DateTime.now().add(const Duration(days: 7)),
    );
  }
  
  /// Determine number of workout days based on activity level
  /// Property 7: 3-5 workout days per week
  static int _determineWorkoutDays(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentary:
      case ActivityLevel.light:
        return AppConstants.minWorkoutDaysPerWeek; // 3
      case ActivityLevel.moderate:
        return 4;
      case ActivityLevel.active:
      case ActivityLevel.veryActive:
        return AppConstants.maxWorkoutDaysPerWeek; // 5
    }
  }
  
  /// Determine primary workout type based on fitness goal
  /// Property 9: Workout type distribution by goal
  static WorkoutType _determineWorkoutType(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.loseWeight:
        return WorkoutType.cardio;
      case FitnessGoal.gainMuscle:
        return WorkoutType.strength;
      case FitnessGoal.maintain:
        return WorkoutType.mixed;
    }
  }
  
  /// Determine workout duration based on activity level
  /// Property 10: Duration between 30-60 minutes
  static int _determineDuration(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentary:
        return AppConstants.minWorkoutDurationMinutes; // 30
      case ActivityLevel.light:
        return 35;
      case ActivityLevel.moderate:
        return 45;
      case ActivityLevel.active:
        return 50;
      case ActivityLevel.veryActive:
        return AppConstants.maxWorkoutDurationMinutes; // 60
    }
  }
  
  /// Create weekly schedule ensuring rest day spacing
  /// Property 8: No more than 3 consecutive workout days
  static List<WorkoutDay> _createWeeklySchedule({
    required int workoutDays,
    required WorkoutType workoutType,
    required int duration,
    required FitnessGoal goal,
  }) {
    final days = DayOfWeek.values;
    final schedule = <WorkoutDay>[];
    
    // Distribute workout days evenly with rest day spacing
    final workoutIndices = _distributeWorkoutDays(workoutDays);
    
    // Create workout type distribution based on goal
    final workoutTypes = _createWorkoutTypeDistribution(workoutDays, goal);
    
    int workoutIndex = 0;
    for (int i = 0; i < 7; i++) {
      if (workoutIndices.contains(i)) {
        final type = workoutTypes[workoutIndex];
        schedule.add(WorkoutDay.workoutDay(
          days[i],
          WorkoutSession(
            type: type,
            durationMinutes: duration,
            exercises: _getExercisesForType(type),
          ),
        ));
        workoutIndex++;
      } else {
        schedule.add(WorkoutDay.restDay(days[i]));
      }
    }
    
    return schedule;
  }
  
  /// Distribute workout days to avoid more than 3 consecutive
  static List<int> _distributeWorkoutDays(int count) {
    switch (count) {
      case 3:
        return [0, 2, 4]; // Mon, Wed, Fri
      case 4:
        return [0, 1, 3, 5]; // Mon, Tue, Thu, Sat
      case 5:
        return [0, 1, 3, 4, 6]; // Mon, Tue, Thu, Fri, Sun
      default:
        return [0, 2, 4];
    }
  }
  
  /// Create workout type distribution based on goal
  /// Property 9: Cardio vs strength distribution
  static List<WorkoutType> _createWorkoutTypeDistribution(
    int count, 
    FitnessGoal goal,
  ) {
    switch (goal) {
      case FitnessGoal.loseWeight:
        // More cardio than strength
        final cardioCount = (count / 2).ceil() + 1;
        final strengthCount = count - cardioCount;
        return [
          ...List.filled(cardioCount.clamp(0, count), WorkoutType.cardio),
          ...List.filled(strengthCount.clamp(0, count), WorkoutType.strength),
        ].take(count).toList();
      
      case FitnessGoal.gainMuscle:
        // More strength than cardio
        final strengthCount = (count / 2).ceil() + 1;
        final cardioCount = count - strengthCount;
        return [
          ...List.filled(strengthCount.clamp(0, count), WorkoutType.strength),
          ...List.filled(cardioCount.clamp(0, count), WorkoutType.cardio),
        ].take(count).toList();
      
      case FitnessGoal.maintain:
        // Balanced mix (difference at most 1)
        final half = count ~/ 2;
        final remainder = count % 2;
        return [
          ...List.filled(half + remainder, WorkoutType.cardio),
          ...List.filled(half, WorkoutType.strength),
        ];
    }
  }
  
  /// Get sample exercises for workout type
  static List<Exercise> _getExercisesForType(WorkoutType type) {
    switch (type) {
      case WorkoutType.cardio:
        return [
          const Exercise(name: 'Warm-up Jog', sets: 1, reps: 1, durationSeconds: 300),
          const Exercise(name: 'Jumping Jacks', sets: 3, reps: 30),
          const Exercise(name: 'High Knees', sets: 3, reps: 30),
          const Exercise(name: 'Burpees', sets: 3, reps: 10),
          const Exercise(name: 'Mountain Climbers', sets: 3, reps: 20),
          const Exercise(name: 'Cool-down Walk', sets: 1, reps: 1, durationSeconds: 300),
        ];
      
      case WorkoutType.strength:
        return [
          const Exercise(name: 'Warm-up', sets: 1, reps: 1, durationSeconds: 300),
          const Exercise(name: 'Push-ups', sets: 3, reps: 12),
          const Exercise(name: 'Squats', sets: 3, reps: 15),
          const Exercise(name: 'Lunges', sets: 3, reps: 12),
          const Exercise(name: 'Plank', sets: 3, reps: 1, durationSeconds: 45),
          const Exercise(name: 'Dumbbell Rows', sets: 3, reps: 12),
          const Exercise(name: 'Cool-down Stretch', sets: 1, reps: 1, durationSeconds: 300),
        ];
      
      case WorkoutType.mixed:
        return [
          const Exercise(name: 'Warm-up', sets: 1, reps: 1, durationSeconds: 300),
          const Exercise(name: 'Jumping Jacks', sets: 2, reps: 30),
          const Exercise(name: 'Push-ups', sets: 3, reps: 10),
          const Exercise(name: 'Squats', sets: 3, reps: 15),
          const Exercise(name: 'High Knees', sets: 2, reps: 30),
          const Exercise(name: 'Plank', sets: 2, reps: 1, durationSeconds: 30),
          const Exercise(name: 'Cool-down', sets: 1, reps: 1, durationSeconds: 300),
        ];
    }
  }
}
