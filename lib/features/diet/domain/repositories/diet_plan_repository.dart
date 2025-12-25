import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/diet_plan.dart';

/// Repository interface for diet plan operations
abstract class DietPlanRepository {
  /// Save a diet plan
  Future<Either<Failure, DietPlan>> savePlan(DietPlan plan);
  
  /// Get the current active diet plan for a user
  Future<Either<Failure, DietPlan?>> getCurrentPlan(String userId);
  
  /// Delete a diet plan
  Future<Either<Failure, void>> deletePlan(String planId);
}
