import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/entities/user_role.dart';
import '../../../profile/domain/entities/user.dart' as app;
import 'firebase_auth_datasource.dart';

/// Supabase implementation of authentication
/// This connects to REAL Supabase backend for user authentication
class SupabaseAuthDataSourceImpl implements FirebaseAuthDataSource {
  final SupabaseClient _client;

  SupabaseAuthDataSourceImpl(this._client);

  @override
  Future<app.User> signInWithGoogle() async {
    throw Exception('Google Sign-In not configured for Supabase');
  }

  @override
  Future<app.User> signInWithApple() async {
    throw Exception('Apple Sign-In not configured for Supabase');
  }

  @override
  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  @override
  Future<app.User> signIn(String email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Sign in failed');
      }

      // Get user profile from database
      final profile = await _getUserProfile(response.user!.id);
      
      return app.User(
        id: response.user!.id,
        email: response.user!.email ?? email,
        displayName: profile?['display_name'] ?? email.split('@').first,
        role: _parseRole(profile?['role']),
        createdAt: DateTime.parse(response.user!.createdAt),
        updatedAt: DateTime.now(),
      );
    } on AuthException catch (e) {
      throw Exception(e.message);
    }
  }

  @override
  Future<app.User> signUp(String email, String password) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Sign up failed');
      }

      // Create user profile in database
      await _createUserProfile(response.user!.id, email);

      return app.User(
        id: response.user!.id,
        email: response.user!.email ?? email,
        displayName: email.split('@').first,
        role: UserRole.free,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } on AuthException catch (e) {
      throw Exception(e.message);
    }
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  Future<app.User?> getCurrentUser() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final profile = await _getUserProfile(user.id);

    return app.User(
      id: user.id,
      email: user.email ?? '',
      displayName: profile?['display_name'] ?? user.email?.split('@').first ?? 'User',
      role: _parseRole(profile?['role']),
      createdAt: DateTime.parse(user.createdAt),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Stream<app.User?> get authStateChanges {
    return _client.auth.onAuthStateChange.map((event) {
      final user = event.session?.user;
      if (user == null) return null;

      return app.User(
        id: user.id,
        email: user.email ?? '',
        displayName: user.email?.split('@').first ?? 'User',
        role: UserRole.free,
        createdAt: DateTime.parse(user.createdAt),
        updatedAt: DateTime.now(),
      );
    });
  }

  // Helper methods
  Future<Map<String, dynamic>?> _getUserProfile(String oderId) async {
    try {
      final response = await _client
          .from('user_profiles')
          .select()
          .eq('user_id', oderId)
          .maybeSingle();
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<void> _createUserProfile(String oderId, String email) async {
    try {
      await _client.from('user_profiles').insert({
        'user_id': oderId,
        'email': email,
        'display_name': email.split('@').first,
        'role': 'free',
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      // Profile might already exist, ignore error
    }
  }

  UserRole _parseRole(String? role) {
    switch (role) {
      case 'admin':
        return UserRole.admin;
      case 'premium':
        return UserRole.premium;
      default:
        return UserRole.free;
    }
  }
}
