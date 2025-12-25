import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/firebase_user_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseUserDataSource dataSource;
  
  UserRepositoryImpl(this.dataSource);
  
  @override
  Future<Either<Failure, User>> getUser(String userId) async {
    try {
      final user = await dataSource.getUser(userId);
      return Right(user);
    } on ServerException catch (e) {
      if (e.message.contains('not found')) {
        return Left(DataFailure.notFound());
      }
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, User>> saveProfile(
    String userId, 
    UserProfile profile,
  ) async {
    try {
      final user = await dataSource.saveProfile(userId, profile);
      return Right(user);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> deleteUser(String userId) async {
    try {
      await dataSource.deleteUser(userId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, double?>> getPreviousWeight(String userId) async {
    try {
      final weight = await dataSource.getPreviousWeight(userId);
      return Right(weight);
    } on ServerException catch (e) {
      return Left(DataFailure(e.message));
    } catch (e) {
      return Left(DataFailure(e.toString()));
    }
  }
}
