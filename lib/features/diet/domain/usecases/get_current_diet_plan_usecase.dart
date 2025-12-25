import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/diet_plan.dart';
import '../repositories/diet_plan_repository.dart';

class GetCurrentDietPlanUseCase implements UseCase<DietPlan?, String> {
  final DietPlanRepository repository;
  
  GetCurrentDietPlanUseCase(this.repository);
  
  @override
  Future<Either<Failure, DietPlan?>> call(String userId) {
    return repository.getCurrentPlan(userId);
  }
}
