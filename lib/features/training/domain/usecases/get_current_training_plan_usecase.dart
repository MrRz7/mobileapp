import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/workout_plan.dart';
import '../repositories/workout_plan_repository.dart';

class GetCurrentTrainingPlanUseCase implements UseCase<WorkoutPlan?, String> {
  final WorkoutPlanRepository repository;
  
  GetCurrentTrainingPlanUseCase(this.repository);
  
  @override
  Future<Either<Failure, WorkoutPlan?>> call(String userId) {
    return repository.getCurrentPlan(userId);
  }
}
