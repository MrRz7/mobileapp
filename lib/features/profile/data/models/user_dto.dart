import '../../../../core/entities/enums.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';

/// Data Transfer Object for User entity
class UserDto {
  final String id;
  final String email;
  final double? weightKg;
  final double? heightCm;
  final int? age;
  final String? gender;
  final String? fitnessGoal;
  final String? activityLevel;
  final String createdAt;
  final String updatedAt;
  
  UserDto({
    required this.id,
    required this.email,
    this.weightKg,
    this.heightCm,
    this.age,
    this.gender,
    this.fitnessGoal,
    this.activityLevel,
    required this.createdAt,
    required this.updatedAt,
  });
  
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as String,
      email: json['email'] as String,
      weightKg: (json['weightKg'] as num?)?.toDouble(),
      heightCm: (json['heightCm'] as num?)?.toDouble(),
      age: json['age'] as int?,
      gender: json['gender'] as String?,
      fitnessGoal: json['fitnessGoal'] as String?,
      activityLevel: json['activityLevel'] as String?,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'weightKg': weightKg,
      'heightCm': heightCm,
      'age': age,
      'gender': gender,
      'fitnessGoal': fitnessGoal,
      'activityLevel': activityLevel,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
  
  User toEntity() {
    UserProfile? profile;
    
    if (weightKg != null && 
        heightCm != null && 
        age != null && 
        fitnessGoal != null && 
        activityLevel != null) {
      profile = UserProfile(
        weightKg: weightKg!,
        heightCm: heightCm!,
        age: age!,
        gender: gender != null ? _parseGender(gender!) : null,
        fitnessGoal: _parseFitnessGoal(fitnessGoal!),
        activityLevel: _parseActivityLevel(activityLevel!),
      );
    }
    
    return User(
      id: id,
      email: email,
      profile: profile,
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
    );
  }
  
  static UserDto fromEntity(User user) {
    return UserDto(
      id: user.id,
      email: user.email,
      weightKg: user.profile?.weightKg,
      heightCm: user.profile?.heightCm,
      age: user.profile?.age,
      gender: user.profile?.gender?.name,
      fitnessGoal: user.profile?.fitnessGoal.name,
      activityLevel: user.profile?.activityLevel.name,
      createdAt: user.createdAt.toIso8601String(),
      updatedAt: user.updatedAt.toIso8601String(),
    );
  }
  
  static Gender _parseGender(String value) {
    return Gender.values.firstWhere(
      (e) => e.name == value,
      orElse: () => Gender.other,
    );
  }
  
  static FitnessGoal _parseFitnessGoal(String value) {
    return FitnessGoal.values.firstWhere(
      (e) => e.name == value,
      orElse: () => FitnessGoal.maintain,
    );
  }
  
  static ActivityLevel _parseActivityLevel(String value) {
    return ActivityLevel.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ActivityLevel.moderate,
    );
  }
}
