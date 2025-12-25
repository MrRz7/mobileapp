import 'package:equatable/equatable.dart';
import '../../../../core/entities/user_role.dart';
import 'user_profile.dart';

/// User entity representing an authenticated user with their profile
class User extends Equatable {
  final String id;
  final String email;
  final String? displayName;
  final UserRole role;
  final UserProfile? profile;
  final DateTime createdAt;
  final DateTime updatedAt;

  const User({
    required this.id,
    required this.email,
    this.displayName,
    this.role = UserRole.free,
    this.profile,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Check if user has completed their profile
  bool get hasCompletedProfile => profile != null;

  /// Check if user is admin
  bool get isAdmin => role == UserRole.admin;

  /// Check if user is premium
  bool get isPremium => role == UserRole.premium || role == UserRole.admin;

  /// Check if user should see ads
  bool get shouldShowAds => role == UserRole.free;

  /// Get display name or email prefix
  String get name => displayName ?? email.split('@').first;

  User copyWith({
    String? id,
    String? email,
    String? displayName,
    UserRole? role,
    UserProfile? profile,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      profile: profile ?? this.profile,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, email, displayName, role, profile, createdAt, updatedAt];
}
