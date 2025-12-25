import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/constants/app_constants.dart';
import '../entities/user_profile.dart';

/// Validates user profile data against defined boundaries
/// **Feature: adaptive-fitness-coach, Property 1: Profile Validation Boundaries**
/// **Validates: Requirements 2.2**
class ValidateProfileUseCase {
  Either<Failure, bool> call(UserProfile profile) {
    final errors = <String>[];
    
    // Validate weight: 20-300kg
    if (profile.weightKg < AppConstants.minWeight || 
        profile.weightKg > AppConstants.maxWeight) {
      errors.add('weight');
    }
    
    // Validate height: 100-250cm
    if (profile.heightCm < AppConstants.minHeight || 
        profile.heightCm > AppConstants.maxHeight) {
      errors.add('height');
    }
    
    // Validate age: 13-120 years
    if (profile.age < AppConstants.minAge || 
        profile.age > AppConstants.maxAge) {
      errors.add('age');
    }
    
    if (errors.isNotEmpty) {
      return Left(ValidationFailure.missingFields(errors));
    }
    
    return const Right(true);
  }
  
  /// Validate individual weight value
  static bool isValidWeight(double weight) {
    return weight >= AppConstants.minWeight && 
           weight <= AppConstants.maxWeight;
  }
  
  /// Validate individual height value
  static bool isValidHeight(double height) {
    return height >= AppConstants.minHeight && 
           height <= AppConstants.maxHeight;
  }
  
  /// Validate individual age value
  static bool isValidAge(int age) {
    return age >= AppConstants.minAge && 
           age <= AppConstants.maxAge;
  }
}
