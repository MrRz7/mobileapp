import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/workout_plan.dart';

/// Repository interface for workout plan operations
abstract class WorkoutPlanRepository {
  /// Save a workout plan
  Future<Either<Failure, WorkoutPlan>> savePlan(WorkoutPlan plan);
  
  /// Get the current active plan for a user
  Future<Either<Failure, WorkoutPlan?>> getCurrentPlan(String userId);
  
  /// Get plan history for a user
  Future<Either<Failure, List<WorkoutPlan>>> getPlanHistory(String userId);
  
  /// Delete a workout plan
  Future<Either<Failure, void>> deletePlan(String planId);
}
