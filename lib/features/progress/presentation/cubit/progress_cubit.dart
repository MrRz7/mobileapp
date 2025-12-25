import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/entities/date_range.dart';
import '../../domain/entities/progress_record.dart';
import '../../domain/entities/progress_summary.dart';
import '../../domain/usecases/log_workout_completion_usecase.dart';
import '../../domain/usecases/log_weight_usecase.dart';
import '../../domain/usecases/get_progress_summary_usecase.dart';

// States
abstract class ProgressState extends Equatable {
  const ProgressState();
  
  @override
  List<Object?> get props => [];
}

class ProgressInitial extends ProgressState {
  const ProgressInitial();
}

class ProgressLoading extends ProgressState {
  const ProgressLoading();
}

class ProgressLoaded extends ProgressState {
  final ProgressSummary summary;
  final List<ProgressRecord> recentRecords;
  
  const ProgressLoaded({
    required this.summary,
    this.recentRecords = const [],
  });
  
  @override
  List<Object?> get props => [summary, recentRecords];
}

class ProgressError extends ProgressState {
  final String message;
  
  const ProgressError(this.message);
  
  @override
  List<Object?> get props => [message];
}

class WorkoutLogged extends ProgressState {
  final ProgressRecord record;
  
  const WorkoutLogged(this.record);
  
  @override
  List<Object?> get props => [record];
}

class WeightLogged extends ProgressState {
  final ProgressRecord record;
  
  const WeightLogged(this.record);
  
  @override
  List<Object?> get props => [record];
}

// Cubit
class ProgressCubit extends Cubit<ProgressState> {
  final LogWorkoutCompletionUseCase logWorkoutCompletionUseCase;
  final LogWeightUseCase logWeightUseCase;
  final GetProgressSummaryUseCase getProgressSummaryUseCase;
  
  ProgressCubit({
    required this.logWorkoutCompletionUseCase,
    required this.logWeightUseCase,
    required this.getProgressSummaryUseCase,
  }) : super(const ProgressInitial());
  
  Future<void> loadProgress(
    String userId, 
    DateRange period, 
    int scheduledWorkouts,
  ) async {
    emit(const ProgressLoading());
    
    final result = await getProgressSummaryUseCase(
      userId, 
      period, 
      scheduledWorkouts,
    );
    
    result.fold(
      (failure) => emit(ProgressError(failure.message)),
      (summary) => emit(ProgressLoaded(summary: summary)),
    );
  }
  
  Future<void> logWorkoutCompletion(String userId, String workoutId) async {
    final result = await logWorkoutCompletionUseCase(userId, workoutId);
    
    result.fold(
      (failure) => emit(ProgressError(failure.message)),
      (record) => emit(WorkoutLogged(record)),
    );
  }
  
  Future<void> logWeight(String userId, double weightKg) async {
    final result = await logWeightUseCase(userId, weightKg);
    
    result.fold(
      (failure) => emit(ProgressError(failure.message)),
      (record) => emit(WeightLogged(record)),
    );
  }
}
