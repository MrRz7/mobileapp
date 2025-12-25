import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/entities/date_range.dart';
import '../../domain/entities/progress_record.dart';
import '../../domain/repositories/progress_repository.dart';
import '../datasources/firebase_progress_datasource.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  final FirebaseProgressDataSource dataSource;
  
  ProgressRepositoryImpl(this.dataSource);
  
  @override
  Future<Either<Failure, ProgressRecord>> saveRecord(ProgressRecord record) async {
    try {
      final savedRecord = await dataSource.saveRecord(record);
      return Right(savedRecord);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<ProgressRecord>>> getRecords(
    String userId, 
    DateRange range,
  ) async {
    try {
      final records = await dataSource.getRecords(userId, range);
      return Right(records);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, ProgressRecord?>> getLatestWeight(String userId) async {
    try {
      final record = await dataSource.getLatestWeight(userId);
      return Right(record);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, int>> getCompletedWorkoutsCount(
    String userId, 
    DateRange range,
  ) async {
    try {
      final count = await dataSource.getCompletedWorkoutsCount(userId, range);
      return Right(count);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, int>> getConsecutiveMissedWorkouts(String userId) async {
    try {
      final count = await dataSource.getConsecutiveMissedWorkouts(userId);
      return Right(count);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
}
