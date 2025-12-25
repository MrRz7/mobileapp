import 'package:equatable/equatable.dart';
import '../../../../core/entities/enums.dart';

/// Health metrics calculated from user profile
class HealthMetrics extends Equatable {
  final double bmi;
  final BmiCategory bmiCategory;
  final int bmr;
  final int tdee;
  final int dailyCalorieTarget;
  
  const HealthMetrics({
    required this.bmi,
    required this.bmiCategory,
    required this.bmr,
    required this.tdee,
    required this.dailyCalorieTarget,
  });
  
  @override
  List<Object?> get props => [bmi, bmiCategory, bmr, tdee, dailyCalorieTarget];
}
