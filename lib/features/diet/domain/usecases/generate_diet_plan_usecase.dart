import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../../../core/constants/app_constants.dart';
import '../entities/diet_plan.dart';
import '../entities/macronutrients.dart';
import '../entities/meal_suggestion.dart';
import '../repositories/diet_plan_repository.dart';
import 'calculate_macros_usecase.dart';

/// Generates a personalized diet plan
/// **Feature: adaptive-fitness-coach, Property 17**
/// **Validates: Requirements 7.5**
class GenerateDietPlanUseCase {
  final DietPlanRepository repository;
  
  GenerateDietPlanUseCase(this.repository);
  
  Future<Either<Failure, DietPlan>> call(
    String userId, 
    int dailyCalories, 
    FitnessGoal goal,
  ) async {
    try {
      final plan = generatePlan(userId, dailyCalories, goal);
      return await repository.savePlan(plan);
    } catch (e) {
      return Left(DomainFailure.generationFailed(e.toString()));
    }
  }
  
  /// Generate plan without saving (for testing)
  static DietPlan generatePlan(
    String userId, 
    int dailyCalories, 
    FitnessGoal goal,
  ) {
    final macros = CalculateMacrosUseCase.calculateGrams(dailyCalories, goal);
    final meals = _generateMealSuggestions(dailyCalories, macros);
    
    return DietPlan(
      id: const Uuid().v4(),
      userId: userId,
      dailyCalories: dailyCalories,
      macros: macros,
      mealSuggestions: meals,
      generatedAt: DateTime.now(),
    );
  }
  
  /// Generate meal suggestions that cover macro targets
  /// Property 17: Total calories within 10% of daily target
  static List<MealSuggestion> _generateMealSuggestions(
    int dailyCalories, 
    Macronutrients dailyMacros,
  ) {
    // Distribute calories: Breakfast 25%, Lunch 35%, Dinner 30%, Snack 10%
    final breakfastCals = (dailyCalories * 0.25).round();
    final lunchCals = (dailyCalories * 0.35).round();
    final dinnerCals = (dailyCalories * 0.30).round();
    final snackCals = (dailyCalories * 0.10).round();
    
    return [
      MealSuggestion(
        id: const Uuid().v4(),
        mealType: MealType.breakfast,
        name: 'Protein Oatmeal with Berries',
        calories: breakfastCals,
        macros: _distributeMacros(dailyMacros, 0.25),
      ),
      MealSuggestion(
        id: const Uuid().v4(),
        mealType: MealType.lunch,
        name: 'Grilled Chicken Salad',
        calories: lunchCals,
        macros: _distributeMacros(dailyMacros, 0.35),
      ),
      MealSuggestion(
        id: const Uuid().v4(),
        mealType: MealType.dinner,
        name: 'Salmon with Vegetables',
        calories: dinnerCals,
        macros: _distributeMacros(dailyMacros, 0.30),
      ),
      MealSuggestion(
        id: const Uuid().v4(),
        mealType: MealType.snack,
        name: 'Greek Yogurt with Nuts',
        calories: snackCals,
        macros: _distributeMacros(dailyMacros, 0.10),
      ),
    ];
  }
  
  /// Distribute daily macros proportionally to a meal
  static Macronutrients _distributeMacros(Macronutrients daily, double ratio) {
    return Macronutrients(
      proteinGrams: (daily.proteinGrams * ratio).round(),
      carbsGrams: (daily.carbsGrams * ratio).round(),
      fatsGrams: (daily.fatsGrams * ratio).round(),
    );
  }
  
  /// Verify meal suggestions are within tolerance of daily target
  static bool validateMealCoverage(DietPlan plan) {
    final totalMealCalories = plan.mealSuggestions
        .fold(0, (sum, meal) => sum + meal.calories);
    
    final tolerance = plan.dailyCalories * AppConstants.mealCalorieTolerance;
    final difference = (totalMealCalories - plan.dailyCalories).abs();
    
    return difference <= tolerance;
  }
}
