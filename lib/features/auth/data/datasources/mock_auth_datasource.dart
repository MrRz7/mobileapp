import 'dart:async';
import '../../../../core/error/exceptions.dart';
import '../../../../core/entities/user_role.dart';
import '../../../../core/data/user_data_store.dart';
import '../../../profile/domain/entities/user.dart';
import 'firebase_auth_datasource.dart';

/// Mock user data with roles
class MockUserData {
  final String email;
  final String password;
  final UserRole role;
  final String displayName;

  const MockUserData({
    required this.email,
    required this.password,
    required this.role,
    required this.displayName,
  });
}

/// Mock implementation of FirebaseAuthDataSource for demo/testing
class MockAuthDataSourceImpl implements FirebaseAuthDataSource {
  User? _currentUser;
  UserRole _currentRole = UserRole.free;
  final _authStateController = StreamController<User?>.broadcast();

  // Simulated user database with roles
  static final Map<String, MockUserData> _users = {
    'admin@fitness.com': const MockUserData(
      email: 'admin@fitness.com',
      password: 'admin123',
      role: UserRole.admin,
      displayName: 'Alex Johnson',
    ),
    'premium@fitness.com': const MockUserData(
      email: 'premium@fitness.com',
      password: 'premium123',
      role: UserRole.premium,
      displayName: 'Sarah Miller',
    ),
    'demo@fitness.com': const MockUserData(
      email: 'demo@fitness.com',
      password: 'demo123',
      role: UserRole.free,
      displayName: 'Mike Chen',
    ),
    'test@test.com': const MockUserData(
      email: 'test@test.com',
      password: 'test123',
      role: UserRole.free,
      displayName: 'Test User',
    ),
  };

  // Track registered users
  final Map<String, MockUserData> _registeredUsers = Map.from(_users);

  UserRole get currentUserRole => _currentRole;

  @override
  Stream<User?> get authStateChanges => _authStateController.stream;

  @override
  Future<User?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<User> signIn(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final userData = _registeredUsers[email.toLowerCase()];
    if (userData != null && userData.password == password) {
      final now = DateTime.now();
      _currentRole = userData.role;
      
      // Set current user in data store
      UserDataStore.setCurrentUser(email);
      final profile = UserDataStore.getUserProfile(email);
      
      _currentUser = User(
        id: 'mock_${email.hashCode}',
        email: email,
        displayName: profile?.displayName ?? userData.displayName,
        role: userData.role,
        createdAt: profile?.memberSince ?? now,
        updatedAt: now,
      );
      _authStateController.add(_currentUser);
      return _currentUser!;
    }
    throw const AuthException(
      'Invalid email or password',
      code: 'wrong-password',
    );
  }

  @override
  Future<User> signUp(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (_registeredUsers.containsKey(email.toLowerCase())) {
      throw const AuthException(
        'Email already in use',
        code: 'email-already-in-use',
      );
    }

    if (password.length < 6) {
      throw const AuthException(
        'Password too weak',
        code: 'weak-password',
      );
    }

    // Register new user as free user
    _registeredUsers[email.toLowerCase()] = MockUserData(
      email: email,
      password: password,
      role: UserRole.free,
      displayName: email.split('@').first,
    );

    final now = DateTime.now();
    _currentRole = UserRole.free;
    
    // Set current user in data store
    UserDataStore.setCurrentUser(email);
    
    _currentUser = User(
      id: 'mock_${email.hashCode}',
      email: email,
      displayName: email.split('@').first,
      role: UserRole.free,
      createdAt: now,
      updatedAt: now,
    );
    _authStateController.add(_currentUser);
    return _currentUser!;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
    _currentRole = UserRole.free;
    UserDataStore.clearCurrentUser();
    _authStateController.add(null);
  }

  @override
  Future<void> resetPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Just simulate success
  }

  @override
  Future<User> signInWithGoogle() async {
    throw const AuthException('Google Sign-In not available in demo mode');
  }

  @override
  Future<User> signInWithApple() async {
    throw const AuthException('Apple Sign-In not available in demo mode');
  }

  void dispose() {
    _authStateController.close();
  }
}
