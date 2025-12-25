import '../../../../core/entities/enums.dart';
import '../../../../core/constants/app_constants.dart';
import '../entities/macronutrients.dart';

/// Calculates macronutrient targets based on calories and fitness goal
/// **Feature: adaptive-fitness-coach, Properties 15-16**
/// **Validates: Requirements 7.1, 7.2, 7.3, 7.4**
class CalculateMacrosUseCase {
  /// Get macro percentages for a fitness goal
  /// Property 15: Macronutrient split by goal
  static Map<String, int> getMacroPercentages(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.loseWeight:
        return {'protein': 40, 'carbs': 30, 'fats': 30};
      case FitnessGoal.gainMuscle:
        return {'protein': 30, 'carbs': 45, 'fats': 25};
      case FitnessGoal.maintain:
        return {'protein': 30, 'carbs': 40, 'fats': 30};
    }
  }
  
  /// Calculate macronutrient grams from calories and percentages
  /// Property 16: Gram calculation
  /// - Protein: (calories × protein%) / 4
  /// - Carbs: (calories × carb%) / 4
  /// - Fats: (calories × fat%) / 9
  static Macronutrients calculateGrams(int dailyCalories, FitnessGoal goal) {
    final percentages = getMacroPercentages(goal);
    
    final proteinCalories = dailyCalories * percentages['protein']! / 100;
    final carbsCalories = dailyCalories * percentages['carbs']! / 100;
    final fatsCalories = dailyCalories * percentages['fats']! / 100;
    
    return Macronutrients(
      proteinGrams: (proteinCalories / AppConstants.caloriesPerGramProtein).round(),
      carbsGrams: (carbsCalories / AppConstants.caloriesPerGramCarbs).round(),
      fatsGrams: (fatsCalories / AppConstants.caloriesPerGramFat).round(),
    );
  }
  
  /// Verify that percentages sum to 100
  static bool validatePercentages(FitnessGoal goal) {
    final percentages = getMacroPercentages(goal);
    final sum = percentages['protein']! + 
                percentages['carbs']! + 
                percentages['fats']!;
    return sum == 100;
  }
}
