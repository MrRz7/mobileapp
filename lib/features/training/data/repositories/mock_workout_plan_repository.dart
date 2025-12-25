import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../domain/entities/workout_plan.dart';
import '../../domain/entities/workout_day.dart';
import '../../domain/entities/workout_session.dart';
import '../../domain/entities/exercise.dart';
import '../../domain/repositories/workout_plan_repository.dart';

class MockWorkoutPlanRepository implements WorkoutPlanRepository {
  final Map<String, WorkoutPlan> _plans = {};
  
  @override
  Future<Either<Failure, WorkoutPlan>> savePlan(WorkoutPlan plan) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _plans[plan.userId] = plan;
    return Right(plan);
  }
  
  @override
  Future<Either<Failure, WorkoutPlan?>> getCurrentPlan(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_plans.containsKey(userId)) {
      return Right(_plans[userId]);
    }
    
    // Return a sample plan for demo
    final samplePlan = _generateSamplePlan(userId);
    _plans[userId] = samplePlan;
    return Right(samplePlan);
  }
  
  @override
  Future<Either<Failure, List<WorkoutPlan>>> getPlanHistory(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final plan = _plans[userId];
    return Right(plan != null ? [plan] : []);
  }
  
  @override
  Future<Either<Failure, void>> deletePlan(String planId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _plans.removeWhere((_, plan) => plan.id == planId);
    return const Right(null);
  }
  
  WorkoutPlan _generateSamplePlan(String userId) {
    return WorkoutPlan(
      id: 'plan_$userId',
      userId: userId,
      weeklySchedule: [
        WorkoutDay.workoutDay(
          DayOfWeek.monday,
          WorkoutSession(
            type: WorkoutType.strength,
            durationMinutes: 45,
            exercises: [
              const Exercise(name: 'Bench Press', sets: 4, reps: 10),
              const Exercise(name: 'Rows', sets: 4, reps: 10),
              const Exercise(name: 'Shoulder Press', sets: 3, reps: 12),
              const Exercise(name: 'Bicep Curls', sets: 3, reps: 12),
            ],
          ),
        ),
        WorkoutDay.workoutDay(
          DayOfWeek.tuesday,
          WorkoutSession(
            type: WorkoutType.cardio,
            durationMinutes: 30,
            exercises: [
              const Exercise(name: 'Running', sets: 1, reps: 1, durationSeconds: 1200),
              const Exercise(name: 'Planks', sets: 3, reps: 1, durationSeconds: 60),
              const Exercise(name: 'Mountain Climbers', sets: 3, reps: 20),
            ],
          ),
        ),
        WorkoutDay.workoutDay(
          DayOfWeek.wednesday,
          WorkoutSession(
            type: WorkoutType.strength,
            durationMinutes: 50,
            exercises: [
              const Exercise(name: 'Squats', sets: 4, reps: 10),
              const Exercise(name: 'Deadlifts', sets: 4, reps: 8),
              const Exercise(name: 'Lunges', sets: 3, reps: 12),
              const Exercise(name: 'Calf Raises', sets: 3, reps: 15),
            ],
          ),
        ),
        WorkoutDay.restDay(DayOfWeek.thursday),
        WorkoutDay.workoutDay(
          DayOfWeek.friday,
          WorkoutSession(
            type: WorkoutType.mixed,
            durationMinutes: 40,
            exercises: [
              const Exercise(name: 'Jump Squats', sets: 3, reps: 15),
              const Exercise(name: 'Push-ups', sets: 3, reps: 15),
              const Exercise(name: 'Kettlebell Swings', sets: 3, reps: 15),
              const Exercise(name: 'Burpees', sets: 3, reps: 10),
            ],
          ),
        ),
        WorkoutDay.restDay(DayOfWeek.saturday),
        WorkoutDay.restDay(DayOfWeek.sunday),
      ],
      generatedAt: DateTime.now(),
    );
  }
}
