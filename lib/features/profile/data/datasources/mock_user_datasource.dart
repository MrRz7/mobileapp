import '../../domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';
import '../../../auth/data/datasources/mock_auth_datasource.dart';
import '../../../../core/entities/enums.dart';

abstract class MockUserDataSource {
  Future<User?> getUser(String userId);
  Future<void> saveUser(User user);
  Future<void> updateProfile(String userId, UserProfile profile);
}

class MockUserDataSourceImpl implements MockUserDataSource {
  final Map<String, User> _users = {};
  
  @override
  Future<User?> getUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _users[userId];
  }
  
  @override
  Future<void> saveUser(User user) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _users[user.id] = user;
  }
  
  @override
  Future<void> updateProfile(String userId, UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final existingUser = _users[userId];
    if (existingUser != null) {
      _users[userId] = User(
        id: existingUser.id,
        email: existingUser.email,
        profile: profile,
        createdAt: existingUser.createdAt,
        updatedAt: DateTime.now(),
      );
    }
  }
}
