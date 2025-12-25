import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/date_range.dart';
import '../../domain/entities/progress_record.dart';
import '../../domain/repositories/progress_repository.dart';

class MockProgressRepository implements ProgressRepository {
  final Map<String, List<ProgressRecord>> _records = {};
  
  @override
  Future<Either<Failure, ProgressRecord>> saveRecord(ProgressRecord record) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _records[record.userId] ??= [];
    _records[record.userId]!.add(record);
    return Right(record);
  }
  
  @override
  Future<Either<Failure, List<ProgressRecord>>> getRecords(
    String userId, 
    DateRange range,
  ) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    var records = _records[userId];
    if (records == null || records.isEmpty) {
      records = _generateSampleRecords(userId);
      _records[userId] = records;
    }
    
    final filtered = records.where((r) => 
      r.timestamp.isAfter(range.start) && 
      r.timestamp.isBefore(range.end.add(const Duration(days: 1)))
    ).toList();
    
    return Right(filtered);
  }
  
  @override
  Future<Either<Failure, ProgressRecord?>> getLatestWeight(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    var records = _records[userId];
    if (records == null || records.isEmpty) {
      records = _generateSampleRecords(userId);
      _records[userId] = records;
    }
    
    final weightRecords = records.where((r) => r.weightKg != null).toList();
    if (weightRecords.isEmpty) return const Right(null);
    
    weightRecords.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return Right(weightRecords.first);
  }
  
  @override
  Future<Either<Failure, int>> getCompletedWorkoutsCount(
    String userId, 
    DateRange range,
  ) async {
    await Future.delayed(const Duration(milliseconds: 100));
    
    var records = _records[userId];
    if (records == null || records.isEmpty) {
      records = _generateSampleRecords(userId);
      _records[userId] = records;
    }
    
    final count = records.where((r) => 
      r.completedWorkoutId != null &&
      r.timestamp.isAfter(range.start) && 
      r.timestamp.isBefore(range.end.add(const Duration(days: 1)))
    ).length;
    
    return Right(count);
  }
  
  @override
  Future<Either<Failure, int>> getConsecutiveMissedWorkouts(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return const Right(0); // No missed workouts in demo
  }
  
  List<ProgressRecord> _generateSampleRecords(String userId) {
    final now = DateTime.now();
    return [
      ProgressRecord(
        id: '1',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 30)),
        weightKg: 82.0,
      ),
      ProgressRecord(
        id: '2',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 28)),
        completedWorkoutId: 'w1',
      ),
      ProgressRecord(
        id: '3',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 23)),
        weightKg: 81.5,
      ),
      ProgressRecord(
        id: '4',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 21)),
        completedWorkoutId: 'w2',
      ),
      ProgressRecord(
        id: '5',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 16)),
        weightKg: 80.8,
      ),
      ProgressRecord(
        id: '6',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 14)),
        completedWorkoutId: 'w3',
      ),
      ProgressRecord(
        id: '7',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 9)),
        weightKg: 80.2,
      ),
      ProgressRecord(
        id: '8',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 7)),
        completedWorkoutId: 'w4',
      ),
      ProgressRecord(
        id: '9',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 2)),
        weightKg: 79.5,
      ),
      ProgressRecord(
        id: '10',
        userId: userId,
        timestamp: now.subtract(const Duration(days: 1)),
        completedWorkoutId: 'w5',
      ),
    ];
  }
}
