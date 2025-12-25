import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/user_repository.dart';

class MockUserRepository implements UserRepository {
  final Map<String, User> _users = {};
  
  @override
  Future<Either<Failure, User>> getUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final user = _users[userId];
    if (user != null) {
      return Right(user);
    }
    
    // Return a new user without profile
    final newUser = User(
      id: userId,
      email: 'user@fitness.com',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _users[userId] = newUser;
    return Right(newUser);
  }
  
  @override
  Future<Either<Failure, User>> saveProfile(String userId, UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final existingUser = _users[userId];
    final now = DateTime.now();
    
    final updatedUser = User(
      id: userId,
      email: existingUser?.email ?? 'user@fitness.com',
      profile: profile,
      createdAt: existingUser?.createdAt ?? now,
      updatedAt: now,
    );
    
    _users[userId] = updatedUser;
    return Right(updatedUser);
  }
  
  @override
  Future<Either<Failure, void>> deleteUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _users.remove(userId);
    return const Right(null);
  }
  
  @override
  Future<Either<Failure, double?>> getPreviousWeight(String userId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final user = _users[userId];
    return Right(user?.profile?.weightKg);
  }
}
