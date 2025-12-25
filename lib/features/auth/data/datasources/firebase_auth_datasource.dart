// Firebase Auth Data Source Interface
// Note: Firebase is disabled. Using MockAuthDataSourceImpl instead.
// To enable Firebase, uncomment firebase dependencies in pubspec.yaml
// and implement this class with actual Firebase Auth.

import '../../../../core/error/exceptions.dart';
import '../../../profile/domain/entities/user.dart';

abstract class FirebaseAuthDataSource {
  Future<User> signUp(String email, String password);
  Future<User> signIn(String email, String password);
  Future<User> signInWithGoogle();
  Future<User> signInWithApple();
  Future<void> signOut();
  Future<void> resetPassword(String email);
  Stream<User?> get authStateChanges;
  Future<User?> getCurrentUser();
}

// Placeholder implementation - use MockAuthDataSourceImpl instead
class FirebaseAuthDataSourceImpl implements FirebaseAuthDataSource {
  FirebaseAuthDataSourceImpl();
  
  @override
  Future<User> signUp(String email, String password) async {
    throw const AuthException('Firebase not configured. Use mock auth.');
  }
  
  @override
  Future<User> signIn(String email, String password) async {
    throw const AuthException('Firebase not configured. Use mock auth.');
  }
  
  @override
  Future<User> signInWithGoogle() async {
    throw const AuthException('Firebase not configured. Use mock auth.');
  }
  
  @override
  Future<User> signInWithApple() async {
    throw const AuthException('Firebase not configured. Use mock auth.');
  }
  
  @override
  Future<void> signOut() async {
    throw const AuthException('Firebase not configured. Use mock auth.');
  }
  
  @override
  Future<void> resetPassword(String email) async {
    throw const AuthException('Firebase not configured. Use mock auth.');
  }
  
  @override
  Stream<User?> get authStateChanges => Stream.value(null);
  
  @override
  Future<User?> getCurrentUser() async => null;
}
