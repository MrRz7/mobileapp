import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/entities/enums.dart';
import '../../domain/entities/diet_plan.dart';
import '../../domain/usecases/generate_diet_plan_usecase.dart';
import '../../domain/usecases/get_current_diet_plan_usecase.dart';

// States
abstract class DietPlanState extends Equatable {
  const DietPlanState();
  
  @override
  List<Object?> get props => [];
}

class DietPlanInitial extends DietPlanState {
  const DietPlanInitial();
}

class DietPlanLoading extends DietPlanState {
  const DietPlanLoading();
}

class DietPlanLoaded extends DietPlanState {
  final DietPlan plan;
  
  const DietPlanLoaded(this.plan);
  
  @override
  List<Object?> get props => [plan];
}

class DietPlanEmpty extends DietPlanState {
  const DietPlanEmpty();
}

class DietPlanError extends DietPlanState {
  final String message;
  
  const DietPlanError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// Cubit
class DietPlanCubit extends Cubit<DietPlanState> {
  final GenerateDietPlanUseCase generateDietPlanUseCase;
  final GetCurrentDietPlanUseCase getCurrentDietPlanUseCase;
  
  DietPlanCubit({
    required this.generateDietPlanUseCase,
    required this.getCurrentDietPlanUseCase,
  }) : super(const DietPlanInitial());
  
  Future<void> loadCurrentPlan(String userId) async {
    emit(const DietPlanLoading());
    
    final result = await getCurrentDietPlanUseCase(userId);
    
    result.fold(
      (failure) => emit(DietPlanError(failure.message)),
      (plan) {
        if (plan == null) {
          emit(const DietPlanEmpty());
        } else {
          emit(DietPlanLoaded(plan));
        }
      },
    );
  }
  
  Future<void> generatePlan(
    String userId, 
    int dailyCalories, 
    FitnessGoal goal,
  ) async {
    emit(const DietPlanLoading());
    
    final result = await generateDietPlanUseCase(userId, dailyCalories, goal);
    
    result.fold(
      (failure) => emit(DietPlanError(failure.message)),
      (plan) => emit(DietPlanLoaded(plan)),
    );
  }
}
