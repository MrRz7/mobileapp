import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/core/entities/enums.dart';
import 'package:adaptive_fitness_coach/core/constants/app_constants.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/entities/user_profile.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/usecases/validate_profile_usecase.dart';

void main() {
  group('Profile Validation', () {
    /// **Feature: adaptive-fitness-coach, Property 1: Profile Validation Boundaries**
    /// **Validates: Requirements 2.2**
    test('should accept valid profiles within boundaries', () {
      final random = Random(42);
      final useCase = ValidateProfileUseCase();
      
      for (int i = 0; i < 100; i++) {
        // Generate valid values within bounds
        final weight = AppConstants.minWeight + 
            random.nextDouble() * (AppConstants.maxWeight - AppConstants.minWeight);
        final height = AppConstants.minHeight + 
            random.nextDouble() * (AppConstants.maxHeight - AppConstants.minHeight);
        final age = AppConstants.minAge + 
            random.nextInt(AppConstants.maxAge - AppConstants.minAge + 1);
        
        final profile = UserProfile(
          weightKg: weight,
          heightCm: height,
          age: age,
          gender: Gender.values[random.nextInt(Gender.values.length)],
          fitnessGoal: FitnessGoal.values[random.nextInt(FitnessGoal.values.length)],
          activityLevel: ActivityLevel.values[random.nextInt(ActivityLevel.values.length)],
        );
        
        final result = useCase.call(profile);
        
        expect(result.isRight(), isTrue,
          reason: 'Valid profile should be accepted: weight=$weight, height=$height, age=$age');
      }
    });

    test('should reject weight outside valid range', () {
      final useCase = ValidateProfileUseCase();
      
      // Test weight below minimum
      final profileLow = UserProfile(
        weightKg: AppConstants.minWeight - 1,
        heightCm: 170,
        age: 25,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileLow).isLeft(), isTrue,
        reason: 'Weight below minimum should be rejected');
      
      // Test weight above maximum
      final profileHigh = UserProfile(
        weightKg: AppConstants.maxWeight + 1,
        heightCm: 170,
        age: 25,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileHigh).isLeft(), isTrue,
        reason: 'Weight above maximum should be rejected');
    });

    test('should reject height outside valid range', () {
      final useCase = ValidateProfileUseCase();
      
      // Test height below minimum
      final profileLow = UserProfile(
        weightKg: 70,
        heightCm: AppConstants.minHeight - 1,
        age: 25,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileLow).isLeft(), isTrue,
        reason: 'Height below minimum should be rejected');
      
      // Test height above maximum
      final profileHigh = UserProfile(
        weightKg: 70,
        heightCm: AppConstants.maxHeight + 1,
        age: 25,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileHigh).isLeft(), isTrue,
        reason: 'Height above maximum should be rejected');
    });

    test('should reject age outside valid range', () {
      final useCase = ValidateProfileUseCase();
      
      // Test age below minimum
      final profileLow = UserProfile(
        weightKg: 70,
        heightCm: 170,
        age: AppConstants.minAge - 1,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileLow).isLeft(), isTrue,
        reason: 'Age below minimum should be rejected');
      
      // Test age above maximum
      final profileHigh = UserProfile(
        weightKg: 70,
        heightCm: 170,
        age: AppConstants.maxAge + 1,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileHigh).isLeft(), isTrue,
        reason: 'Age above maximum should be rejected');
    });

    test('should accept boundary values', () {
      final useCase = ValidateProfileUseCase();
      
      // Test minimum boundary values
      final profileMin = UserProfile(
        weightKg: AppConstants.minWeight,
        heightCm: AppConstants.minHeight,
        age: AppConstants.minAge,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileMin).isRight(), isTrue,
        reason: 'Minimum boundary values should be accepted');
      
      // Test maximum boundary values
      final profileMax = UserProfile(
        weightKg: AppConstants.maxWeight,
        heightCm: AppConstants.maxHeight,
        age: AppConstants.maxAge,
        fitnessGoal: FitnessGoal.maintain,
        activityLevel: ActivityLevel.moderate,
      );
      expect(useCase.call(profileMax).isRight(), isTrue,
        reason: 'Maximum boundary values should be accepted');
    });

    test('static validation methods should work correctly', () {
      // Weight validation
      expect(ValidateProfileUseCase.isValidWeight(AppConstants.minWeight), isTrue);
      expect(ValidateProfileUseCase.isValidWeight(AppConstants.maxWeight), isTrue);
      expect(ValidateProfileUseCase.isValidWeight(AppConstants.minWeight - 0.1), isFalse);
      expect(ValidateProfileUseCase.isValidWeight(AppConstants.maxWeight + 0.1), isFalse);
      
      // Height validation
      expect(ValidateProfileUseCase.isValidHeight(AppConstants.minHeight), isTrue);
      expect(ValidateProfileUseCase.isValidHeight(AppConstants.maxHeight), isTrue);
      expect(ValidateProfileUseCase.isValidHeight(AppConstants.minHeight - 0.1), isFalse);
      expect(ValidateProfileUseCase.isValidHeight(AppConstants.maxHeight + 0.1), isFalse);
      
      // Age validation
      expect(ValidateProfileUseCase.isValidAge(AppConstants.minAge), isTrue);
      expect(ValidateProfileUseCase.isValidAge(AppConstants.maxAge), isTrue);
      expect(ValidateProfileUseCase.isValidAge(AppConstants.minAge - 1), isFalse);
      expect(ValidateProfileUseCase.isValidAge(AppConstants.maxAge + 1), isFalse);
    });
  });
}
