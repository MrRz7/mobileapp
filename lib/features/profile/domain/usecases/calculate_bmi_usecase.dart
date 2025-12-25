import 'dart:math';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../../../core/constants/app_constants.dart';

/// Calculates BMI from weight and height
/// **Feature: adaptive-fitness-coach, Property 2: BMI Calculation Correctness**
/// **Validates: Requirements 3.1, 3.3**
class CalculateBmiUseCase {
  /// Calculate BMI: weight(kg) / height(m)²
  /// Returns BMI rounded to one decimal place
  Either<Failure, double> call(double weightKg, double heightCm) {
    // Validate inputs
    if (weightKg < AppConstants.minWeight || weightKg > AppConstants.maxWeight) {
      return Left(ValidationFailure.invalidWeight());
    }
    if (heightCm < AppConstants.minHeight || heightCm > AppConstants.maxHeight) {
      return Left(ValidationFailure.invalidHeight());
    }
    
    // Convert height to meters
    final heightM = heightCm / 100;
    
    // Calculate BMI
    final bmi = weightKg / pow(heightM, 2);
    
    // Round to one decimal place
    final roundedBmi = (bmi * 10).round() / 10;
    
    return Right(roundedBmi);
  }
  
  /// Pure calculation without validation (for testing)
  static double calculate(double weightKg, double heightCm) {
    final heightM = heightCm / 100;
    final bmi = weightKg / pow(heightM, 2);
    return (bmi * 10).round() / 10;
  }
}

/// Categorizes BMI value into health categories
/// **Feature: adaptive-fitness-coach, Property 3: BMI Category Classification**
/// **Validates: Requirements 3.2**
class GetBmiCategoryUseCase {
  BmiCategory call(double bmi) {
    if (bmi < AppConstants.bmiUnderweightThreshold) {
      return BmiCategory.underweight;
    } else if (bmi < AppConstants.bmiNormalThreshold) {
      return BmiCategory.normal;
    } else if (bmi < AppConstants.bmiOverweightThreshold) {
      return BmiCategory.overweight;
    } else {
      return BmiCategory.obese;
    }
  }
  
  /// Static method for direct categorization
  static BmiCategory categorize(double bmi) {
    if (bmi < AppConstants.bmiUnderweightThreshold) {
      return BmiCategory.underweight;
    } else if (bmi < AppConstants.bmiNormalThreshold) {
      return BmiCategory.normal;
    } else if (bmi < AppConstants.bmiOverweightThreshold) {
      return BmiCategory.overweight;
    } else {
      return BmiCategory.obese;
    }
  }
}
