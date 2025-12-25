import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../entities/user_profile.dart';

/// Repository interface for user data operations
abstract class UserRepository {
  /// Get user by ID
  Future<Either<Failure, User>> getUser(String userId);
  
  /// Save or update user profile
  Future<Either<Failure, User>> saveProfile(String userId, UserProfile profile);
  
  /// Delete user account and all associated data
  Future<Either<Failure, void>> deleteUser(String userId);
  
  /// Get the previous weight for comparison
  Future<Either<Failure, double?>> getPreviousWeight(String userId);
}
