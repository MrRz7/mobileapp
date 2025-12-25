import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';

/// Calculates Total Daily Energy Expenditure
/// **Feature: adaptive-fitness-coach, Property 5: TDEE Calculation**
/// **Validates: Requirements 4.2**
class CalculateTdeeUseCase {
  /// Calculate TDEE: BMR × activity factor
  /// Activity factors:
  /// - Sedentary: 1.2
  /// - Light: 1.375
  /// - Moderate: 1.55
  /// - Active: 1.725
  /// - Very Active: 1.9
  Either<Failure, int> call(int bmr, ActivityLevel activityLevel) {
    if (bmr <= 0) {
      return Left(DomainFailure.invalidInput('BMR must be positive'));
    }
    
    final tdee = calculate(bmr, activityLevel);
    return Right(tdee);
  }
  
  /// Pure calculation for testing
  static int calculate(int bmr, ActivityLevel activityLevel) {
    return (bmr * activityLevel.factor).round();
  }
}
