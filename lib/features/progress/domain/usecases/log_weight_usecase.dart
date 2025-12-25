import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/failures.dart';
import '../entities/progress_record.dart';
import '../repositories/progress_repository.dart';

/// Logs a weight measurement
/// **Feature: adaptive-fitness-coach, Property 19**
/// **Validates: Requirements 8.2**
class LogWeightUseCase {
  final ProgressRepository repository;
  
  LogWeightUseCase(this.repository);
  
  Future<Either<Failure, ProgressRecord>> call(
    String userId, 
    double weightKg,
  ) async {
    final record = createRecord(userId, weightKg);
    return repository.saveRecord(record);
  }
  
  /// Create a weight log record
  /// Property 19: Record contains non-null timestamp and weight value
  static ProgressRecord createRecord(String userId, double weightKg) {
    return ProgressRecord(
      id: const Uuid().v4(),
      userId: userId,
      timestamp: DateTime.now(),
      weightKg: weightKg,
    );
  }
  
  /// Validate that a weight log record has required fields
  static bool validateRecord(ProgressRecord record) {
    return record.weightKg != null;
  }
}
