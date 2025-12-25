import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/date_range.dart';
import '../entities/progress_record.dart';
import '../entities/progress_summary.dart';
import '../repositories/progress_repository.dart';
import 'calculate_consistency_score_usecase.dart';

class GetProgressSummaryUseCase {
  final ProgressRepository repository;
  
  GetProgressSummaryUseCase(this.repository);
  
  Future<Either<Failure, ProgressSummary>> call(
    String userId, 
    DateRange period,
    int scheduledWorkouts,
  ) async {
    // Get all records for the period
    final recordsResult = await repository.getRecords(userId, period);
    
    return recordsResult.fold(
      (failure) => Left(failure),
      (records) {
        final summary = calculateSummary(records, period, scheduledWorkouts);
        return Right(summary);
      },
    );
  }
  
  /// Calculate summary from records
  static ProgressSummary calculateSummary(
    List<ProgressRecord> records,
    DateRange period,
    int scheduledWorkouts,
  ) {
    // Get weight records sorted by timestamp
    final weightRecords = records
        .where((r) => r.weightKg != null)
        .toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    
    // Calculate weight change
    double weightChange = 0.0;
    if (weightRecords.length >= 2) {
      weightChange = weightRecords.last.weightKg! - weightRecords.first.weightKg!;
    }
    
    // Count completed workouts
    final completedWorkouts = records
        .where((r) => r.completedWorkoutId != null)
        .length;
    
    // Calculate consistency score
    final consistencyScore = CalculateConsistencyScoreUseCase.calculate(
      completedWorkouts,
      scheduledWorkouts,
    );
    
    return ProgressSummary(
      weightChange: weightChange,
      completedWorkouts: completedWorkouts,
      scheduledWorkouts: scheduledWorkouts,
      consistencyScore: consistencyScore,
      period: period,
    );
  }
}
