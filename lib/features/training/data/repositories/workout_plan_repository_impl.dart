import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/workout_plan.dart';
import '../../domain/repositories/workout_plan_repository.dart';
import '../datasources/firebase_workout_plan_datasource.dart';

class WorkoutPlanRepositoryImpl implements WorkoutPlanRepository {
  final FirebaseWorkoutPlanDataSource dataSource;
  
  WorkoutPlanRepositoryImpl(this.dataSource);
  
  @override
  Future<Either<Failure, WorkoutPlan>> savePlan(WorkoutPlan plan) async {
    try {
      final savedPlan = await dataSource.savePlan(plan);
      return Right(savedPlan);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, WorkoutPlan?>> getCurrentPlan(String userId) async {
    try {
      final plan = await dataSource.getCurrentPlan(userId);
      return Right(plan);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<WorkoutPlan>>> getPlanHistory(String userId) async {
    try {
      final plans = await dataSource.getPlanHistory(userId);
      return Right(plans);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> deletePlan(String planId) async {
    try {
      await dataSource.deletePlan(planId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
}
