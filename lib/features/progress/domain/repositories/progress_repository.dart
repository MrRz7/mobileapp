import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/date_range.dart';
import '../entities/progress_record.dart';

/// Repository interface for progress tracking operations
abstract class ProgressRepository {
  /// Save a progress record
  Future<Either<Failure, ProgressRecord>> saveRecord(ProgressRecord record);
  
  /// Get progress records for a user within a date range
  Future<Either<Failure, List<ProgressRecord>>> getRecords(
    String userId, 
    DateRange range,
  );
  
  /// Get the latest weight record for a user
  Future<Either<Failure, ProgressRecord?>> getLatestWeight(String userId);
  
  /// Get count of completed workouts in a date range
  Future<Either<Failure, int>> getCompletedWorkoutsCount(
    String userId, 
    DateRange range,
  );
  
  /// Get consecutive missed workouts count
  Future<Either<Failure, int>> getConsecutiveMissedWorkouts(String userId);
}
