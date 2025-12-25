import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../profile/domain/entities/user_profile.dart';
import '../../domain/entities/workout_plan.dart';
import '../../domain/usecases/generate_training_plan_usecase.dart';
import '../../domain/usecases/get_current_training_plan_usecase.dart';

// States
abstract class TrainingPlanState extends Equatable {
  const TrainingPlanState();
  
  @override
  List<Object?> get props => [];
}

class TrainingPlanInitial extends TrainingPlanState {
  const TrainingPlanInitial();
}

class TrainingPlanLoading extends TrainingPlanState {
  const TrainingPlanLoading();
}

class TrainingPlanLoaded extends TrainingPlanState {
  final WorkoutPlan plan;
  
  const TrainingPlanLoaded(this.plan);
  
  @override
  List<Object?> get props => [plan];
}

class TrainingPlanEmpty extends TrainingPlanState {
  const TrainingPlanEmpty();
}

class TrainingPlanError extends TrainingPlanState {
  final String message;
  
  const TrainingPlanError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// Cubit
class TrainingPlanCubit extends Cubit<TrainingPlanState> {
  final GenerateTrainingPlanUseCase generateTrainingPlanUseCase;
  final GetCurrentTrainingPlanUseCase getCurrentTrainingPlanUseCase;
  
  TrainingPlanCubit({
    required this.generateTrainingPlanUseCase,
    required this.getCurrentTrainingPlanUseCase,
  }) : super(const TrainingPlanInitial());
  
  Future<void> loadCurrentPlan(String userId) async {
    emit(const TrainingPlanLoading());
    
    final result = await getCurrentTrainingPlanUseCase(userId);
    
    result.fold(
      (failure) => emit(TrainingPlanError(failure.message)),
      (plan) {
        if (plan == null) {
          emit(const TrainingPlanEmpty());
        } else {
          emit(TrainingPlanLoaded(plan));
        }
      },
    );
  }
  
  Future<void> generatePlan(String userId, UserProfile profile) async {
    emit(const TrainingPlanLoading());
    
    final result = await generateTrainingPlanUseCase(userId, profile);
    
    result.fold(
      (failure) => emit(TrainingPlanError(failure.message)),
      (plan) => emit(TrainingPlanLoaded(plan)),
    );
  }
}
