import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/diet_plan.dart';
import '../../domain/repositories/diet_plan_repository.dart';
import '../datasources/firebase_diet_plan_datasource.dart';

class DietPlanRepositoryImpl implements DietPlanRepository {
  final FirebaseDietPlanDataSource dataSource;
  
  DietPlanRepositoryImpl(this.dataSource);
  
  @override
  Future<Either<Failure, DietPlan>> savePlan(DietPlan plan) async {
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
  Future<Either<Failure, DietPlan?>> getCurrentPlan(String userId) async {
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
