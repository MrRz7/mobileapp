import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/core/entities/enums.dart';
import 'package:adaptive_fitness_coach/core/constants/app_constants.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/usecases/calculate_bmi_usecase.dart';

void main() {
  group('BMI Calculation', () {
    /// **Feature: adaptive-fitness-coach, Property 2: BMI Calculation Correctness**
    /// **Validates: Requirements 3.1, 3.3**
    test('should calculate BMI correctly for any valid weight and height', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        // Generate random valid weight (20-300 kg)
        final weight = AppConstants.minWeight + 
            random.nextDouble() * (AppConstants.maxWeight - AppConstants.minWeight);
        
        // Generate random valid height (100-250 cm)
        final height = AppConstants.minHeight + 
            random.nextDouble() * (AppConstants.maxHeight - AppConstants.minHeight);
        
        // Calculate expected BMI
        final heightM = height / 100;
        final expectedBmi = weight / pow(heightM, 2);
        final roundedExpected = (expectedBmi * 10).round() / 10;
        
        // Calculate actual BMI
        final result = CalculateBmiUseCase.calculate(weight, height);
        
        expect(result, equals(roundedExpected),
          reason: 'BMI for weight=$weight, height=$height should be $roundedExpected');
      }
    });

    test('should reject weight outside valid range', () {
      final useCase = CalculateBmiUseCase();
      
      // Test weight below minimum
      final resultLow = useCase.call(15.0, 170.0);
      expect(resultLow.isLeft(), isTrue);
      
      // Test weight above maximum
      final resultHigh = useCase.call(350.0, 170.0);
      expect(resultHigh.isLeft(), isTrue);
    });

    test('should reject height outside valid range', () {
      final useCase = CalculateBmiUseCase();
      
      // Test height below minimum
      final resultLow = useCase.call(70.0, 90.0);
      expect(resultLow.isLeft(), isTrue);
      
      // Test height above maximum
      final resultHigh = useCase.call(70.0, 260.0);
      expect(resultHigh.isLeft(), isTrue);
    });
  });

  group('BMI Category Classification', () {
    /// **Feature: adaptive-fitness-coach, Property 3: BMI Category Classification**
    /// **Validates: Requirements 3.2**
    test('should categorize BMI correctly for any BMI value', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        // Generate random BMI value (10-50 range covers all categories)
        final bmi = 10.0 + random.nextDouble() * 40.0;
        
        final category = GetBmiCategoryUseCase.categorize(bmi);
        
        if (bmi < AppConstants.bmiUnderweightThreshold) {
          expect(category, equals(BmiCategory.underweight),
            reason: 'BMI $bmi should be underweight');
        } else if (bmi < AppConstants.bmiNormalThreshold) {
          expect(category, equals(BmiCategory.normal),
            reason: 'BMI $bmi should be normal');
        } else if (bmi < AppConstants.bmiOverweightThreshold) {
          expect(category, equals(BmiCategory.overweight),
            reason: 'BMI $bmi should be overweight');
        } else {
          expect(category, equals(BmiCategory.obese),
            reason: 'BMI $bmi should be obese');
        }
      }
    });

    test('should handle boundary values correctly', () {
      // Test exact boundary values
      expect(GetBmiCategoryUseCase.categorize(18.4), equals(BmiCategory.underweight));
      expect(GetBmiCategoryUseCase.categorize(18.5), equals(BmiCategory.normal));
      expect(GetBmiCategoryUseCase.categorize(24.9), equals(BmiCategory.normal));
      expect(GetBmiCategoryUseCase.categorize(25.0), equals(BmiCategory.overweight));
      expect(GetBmiCategoryUseCase.categorize(29.9), equals(BmiCategory.overweight));
      expect(GetBmiCategoryUseCase.categorize(30.0), equals(BmiCategory.obese));
    });
  });
}
