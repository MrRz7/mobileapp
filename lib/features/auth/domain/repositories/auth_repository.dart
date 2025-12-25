import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';

/// Repository interface for authentication operations
abstract class AuthRepository {
  /// Sign up with email and password
  Future<Either<Failure, User>> signUp(String email, String password);
  
  /// Sign in with email and password
  Future<Either<Failure, User>> signIn(String email, String password);
  
  /// Sign in with Google OAuth
  Future<Either<Failure, User>> signInWithGoogle();
  
  /// Sign in with Apple OAuth
  Future<Either<Failure, User>> signInWithApple();
  
  /// Sign out the current user
  Future<Either<Failure, void>> signOut();
  
  /// Send password reset email
  Future<Either<Failure, void>> resetPassword(String email);
  
  /// Stream of authentication state changes
  Stream<User?> get authStateChanges;
  
  /// Get the currently authenticated user
  Future<Either<Failure, User?>> getCurrentUser();
}
