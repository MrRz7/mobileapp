import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../entities/user_profile.dart';

/// Calculates Basal Metabolic Rate using Mifflin-St Jeor equation
/// **Feature: adaptive-fitness-coach, Property 4: BMR Calculation (Mifflin-St Jeor)**
/// **Validates: Requirements 4.1**
class CalculateBmrUseCase {
  /// Calculate BMR using Mifflin-St Jeor equation:
  /// Male: (10 × weight) + (6.25 × height) - (5 × age) + 5
  /// Female: (10 × weight) + (6.25 × height) - (5 × age) - 161
  /// For 'other' gender, uses average of male and female formulas
  Either<Failure, int> call(UserProfile profile) {
    if (profile.gender == null) {
      return Left(DomainFailure.incompleteProfile(['gender']));
    }
    
    final bmr = calculate(
      weightKg: profile.weightKg,
      heightCm: profile.heightCm,
      age: profile.age,
      gender: profile.gender!,
    );
    
    return Right(bmr);
  }
  
  /// Pure calculation for testing
  static int calculate({
    required double weightKg,
    required double heightCm,
    required int age,
    required Gender gender,
  }) {
    final baseCalc = (10 * weightKg) + (6.25 * heightCm) - (5 * age);
    
    switch (gender) {
      case Gender.male:
        return (baseCalc + 5).round();
      case Gender.female:
        return (baseCalc - 161).round();
      case Gender.other:
        // Average of male and female formulas
        final male = baseCalc + 5;
        final female = baseCalc - 161;
        return ((male + female) / 2).round();
    }
  }
}
