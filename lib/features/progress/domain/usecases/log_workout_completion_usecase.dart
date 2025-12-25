import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/failures.dart';
import '../entities/progress_record.dart';
import '../repositories/progress_repository.dart';

/// Logs a completed workout
/// **Feature: adaptive-fitness-coach, Property 18**
/// **Validates: Requirements 8.1**
class LogWorkoutCompletionUseCase {
  final ProgressRepository repository;
  
  LogWorkoutCompletionUseCase(this.repository);
  
  Future<Either<Failure, ProgressRecord>> call(
    String userId, 
    String workoutId,
  ) async {
    final record = createRecord(userId, workoutId);
    return repository.saveRecord(record);
  }
  
  /// Create a workout completion record
  /// Property 18: Record contains non-null timestamp and workout ID
  static ProgressRecord createRecord(String userId, String workoutId) {
    return ProgressRecord(
      id: const Uuid().v4(),
      userId: userId,
      timestamp: DateTime.now(),
      completedWorkoutId: workoutId,
    );
  }
  
  /// Validate that a workout completion record has required fields
  static bool validateRecord(ProgressRecord record) {
    return record.completedWorkoutId != null;
  }
}
