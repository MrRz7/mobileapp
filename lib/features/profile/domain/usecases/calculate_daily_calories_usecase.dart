import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../../../core/constants/app_constants.dart';

/// Calculates daily calorie target based on TDEE and fitness goal
/// **Feature: adaptive-fitness-coach, Property 6: Daily Calorie Target by Goal**
/// **Validates: Requirements 4.3, 4.4, 4.5, 4.6**
class CalculateDailyCaloriesUseCase {
  /// Calculate daily calorie target:
  /// - Lose weight: TDEE - 500
  /// - Gain muscle: TDEE + 300
  /// - Maintain: TDEE
  /// Result rounded to nearest whole number
  Either<Failure, int> call(int tdee, FitnessGoal goal) {
    if (tdee <= 0) {
      return Left(DomainFailure.invalidInput('TDEE must be positive'));
    }
    
    final calories = calculate(tdee, goal);
    return Right(calories);
  }
  
  /// Pure calculation for testing
  static int calculate(int tdee, FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.loseWeight:
        return tdee - AppConstants.calorieDeficitForWeightLoss;
      case FitnessGoal.gainMuscle:
        return tdee + AppConstants.calorieSurplusForMuscleGain;
      case FitnessGoal.maintain:
        return tdee;
    }
  }
}
