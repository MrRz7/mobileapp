import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_profile.dart';
import '../entities/health_metrics.dart';
import 'calculate_bmi_usecase.dart';
import 'calculate_bmr_usecase.dart';
import 'calculate_tdee_usecase.dart';
import 'calculate_daily_calories_usecase.dart';

/// Calculates all health metrics from user profile
class CalculateHealthMetricsUseCase {
  Either<Failure, HealthMetrics> call(UserProfile profile) {
    // Calculate BMI
    final bmiResult = CalculateBmiUseCase().call(
      profile.weightKg, 
      profile.heightCm,
    );
    
    return bmiResult.fold(
      (failure) => Left(failure),
      (bmi) {
        // Get BMI category
        final bmiCategory = GetBmiCategoryUseCase.categorize(bmi);
        
        // Calculate BMR (requires gender)
        if (profile.gender == null) {
          return Left(DomainFailure.incompleteProfile(['gender']));
        }
        
        final bmr = CalculateBmrUseCase.calculate(
          weightKg: profile.weightKg,
          heightCm: profile.heightCm,
          age: profile.age,
          gender: profile.gender!,
        );
        
        // Calculate TDEE
        final tdee = CalculateTdeeUseCase.calculate(bmr, profile.activityLevel);
        
        // Calculate daily calorie target
        final dailyCalories = CalculateDailyCaloriesUseCase.calculate(
          tdee, 
          profile.fitnessGoal,
        );
        
        return Right(HealthMetrics(
          bmi: bmi,
          bmiCategory: bmiCategory,
          bmr: bmr,
          tdee: tdee,
          dailyCalorieTarget: dailyCalories,
        ));
      },
    );
  }
}
