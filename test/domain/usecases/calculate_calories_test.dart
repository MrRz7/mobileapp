import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/core/entities/enums.dart';
import 'package:adaptive_fitness_coach/core/constants/app_constants.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/usecases/calculate_bmr_usecase.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/usecases/calculate_tdee_usecase.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/usecases/calculate_daily_calories_usecase.dart';

void main() {
  group('BMR Calculation (Mifflin-St Jeor)', () {
    /// **Feature: adaptive-fitness-coach, Property 4: BMR Calculation (Mifflin-St Jeor)**
    /// **Validates: Requirements 4.1**
    test('should calculate BMR correctly for any valid profile', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final weight = 40.0 + random.nextDouble() * 100; // 40-140 kg
        final height = 140.0 + random.nextDouble() * 60; // 140-200 cm
        final age = 18 + random.nextInt(60); // 18-77 years
        final gender = Gender.values[random.nextInt(2)]; // male or female
        
        final result = CalculateBmrUseCase.calculate(
          weightKg: weight,
          heightCm: height,
          age: age,
          gender: gender,
        );
        
        // Calculate expected BMR
        final baseCalc = (10 * weight) + (6.25 * height) - (5 * age);
        int expectedBmr;
        
        if (gender == Gender.male) {
          expectedBmr = (baseCalc + 5).round();
        } else {
          expectedBmr = (baseCalc - 161).round();
        }
        
        expect(result, equals(expectedBmr),
          reason: 'BMR for weight=$weight, height=$height, age=$age, gender=$gender');
      }
    });
  });

  group('TDEE Calculation', () {
    /// **Feature: adaptive-fitness-coach, Property 5: TDEE Calculation**
    /// **Validates: Requirements 4.2**
    test('should calculate TDEE correctly for any BMR and activity level', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final bmr = 1200 + random.nextInt(1000); // 1200-2200 BMR
        final activityLevel = ActivityLevel.values[random.nextInt(ActivityLevel.values.length)];
        
        final result = CalculateTdeeUseCase.calculate(bmr, activityLevel);
        
        // Calculate expected TDEE
        final expectedTdee = (bmr * activityLevel.factor).round();
        
        expect(result, equals(expectedTdee),
          reason: 'TDEE for BMR=$bmr, activity=$activityLevel');
      }
    });

    test('should use correct activity factors', () {
      const bmr = 1500;
      
      expect(CalculateTdeeUseCase.calculate(bmr, ActivityLevel.sedentary), 
        equals((bmr * 1.2).round()));
      expect(CalculateTdeeUseCase.calculate(bmr, ActivityLevel.light), 
        equals((bmr * 1.375).round()));
      expect(CalculateTdeeUseCase.calculate(bmr, ActivityLevel.moderate), 
        equals((bmr * 1.55).round()));
      expect(CalculateTdeeUseCase.calculate(bmr, ActivityLevel.active), 
        equals((bmr * 1.725).round()));
      expect(CalculateTdeeUseCase.calculate(bmr, ActivityLevel.veryActive), 
        equals((bmr * 1.9).round()));
    });
  });

  group('Daily Calorie Target', () {
    /// **Feature: adaptive-fitness-coach, Property 6: Daily Calorie Target by Goal**
    /// **Validates: Requirements 4.3, 4.4, 4.5, 4.6**
    test('should calculate daily calories correctly for any TDEE and goal', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final tdee = 1500 + random.nextInt(1500); // 1500-3000 TDEE
        final goal = FitnessGoal.values[random.nextInt(FitnessGoal.values.length)];
        
        final result = CalculateDailyCaloriesUseCase.calculate(tdee, goal);
        
        // Calculate expected calories
        int expectedCalories;
        switch (goal) {
          case FitnessGoal.loseWeight:
            expectedCalories = tdee - AppConstants.calorieDeficitForWeightLoss;
            break;
          case FitnessGoal.gainMuscle:
            expectedCalories = tdee + AppConstants.calorieSurplusForMuscleGain;
            break;
          case FitnessGoal.maintain:
            expectedCalories = tdee;
            break;
        }
        
        expect(result, equals(expectedCalories),
          reason: 'Calories for TDEE=$tdee, goal=$goal');
      }
    });

    test('should apply correct adjustments for each goal', () {
      const tdee = 2000;
      
      expect(CalculateDailyCaloriesUseCase.calculate(tdee, FitnessGoal.loseWeight), 
        equals(tdee - 500));
      expect(CalculateDailyCaloriesUseCase.calculate(tdee, FitnessGoal.gainMuscle), 
        equals(tdee + 300));
      expect(CalculateDailyCaloriesUseCase.calculate(tdee, FitnessGoal.maintain), 
        equals(tdee));
    });
  });
}
