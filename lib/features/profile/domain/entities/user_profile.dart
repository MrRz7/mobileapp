import 'package:equatable/equatable.dart';
import '../../../../core/entities/enums.dart';

/// User profile containing health and fitness information
class UserProfile extends Equatable {
  final double weightKg;
  final double heightCm;
  final int age;
  final Gender? gender;
  final FitnessGoal fitnessGoal;
  final ActivityLevel activityLevel;
  
  const UserProfile({
    required this.weightKg,
    required this.heightCm,
    required this.age,
    this.gender,
    required this.fitnessGoal,
    required this.activityLevel,
  });
  
  UserProfile copyWith({
    double? weightKg,
    double? heightCm,
    int? age,
    Gender? gender,
    FitnessGoal? fitnessGoal,
    ActivityLevel? activityLevel,
  }) {
    return UserProfile(
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      activityLevel: activityLevel ?? this.activityLevel,
    );
  }
  
  @override
  List<Object?> get props => [
    weightKg, 
    heightCm, 
    age, 
    gender, 
    fitnessGoal, 
    activityLevel,
  ];
}
