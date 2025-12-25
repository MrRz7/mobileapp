import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/entities/enums.dart';
import '../../domain/entities/diet_plan.dart';
import '../../domain/entities/macronutrients.dart';
import '../../domain/entities/meal_suggestion.dart';
import '../../domain/repositories/diet_plan_repository.dart';

class MockDietPlanRepository implements DietPlanRepository {
  final Map<String, DietPlan> _plans = {};
  
  @override
  Future<Either<Failure, DietPlan>> savePlan(DietPlan plan) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _plans[plan.userId] = plan;
    return Right(plan);
  }
  
  @override
  Future<Either<Failure, DietPlan?>> getCurrentPlan(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_plans.containsKey(userId)) {
      return Right(_plans[userId]);
    }
    
    // Return a sample plan for demo
    final samplePlan = _generateSamplePlan(userId);
    _plans[userId] = samplePlan;
    return Right(samplePlan);
  }
  
  @override
  Future<Either<Failure, void>> deletePlan(String planId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _plans.removeWhere((_, plan) => plan.id == planId);
    return const Right(null);
  }
  
  DietPlan _generateSamplePlan(String userId) {
    return DietPlan(
      id: 'diet_$userId',
      userId: userId,
      dailyCalories: 2200,
      macros: const Macronutrients(
        proteinGrams: 165,
        carbsGrams: 220,
        fatsGrams: 73,
      ),
      mealSuggestions: [
        MealSuggestion(
          id: 'm1',
          name: 'Protein Oatmeal',
          mealType: MealType.breakfast,
          calories: 450,
          macros: const Macronutrients(
            proteinGrams: 30,
            carbsGrams: 55,
            fatsGrams: 12,
          ),
        ),
        MealSuggestion(
          id: 'm2',
          name: 'Greek Yogurt Parfait',
          mealType: MealType.snack,
          calories: 250,
          macros: const Macronutrients(
            proteinGrams: 20,
            carbsGrams: 30,
            fatsGrams: 5,
          ),
        ),
        MealSuggestion(
          id: 'm3',
          name: 'Grilled Chicken Salad',
          mealType: MealType.lunch,
          calories: 550,
          macros: const Macronutrients(
            proteinGrams: 45,
            carbsGrams: 35,
            fatsGrams: 22,
          ),
        ),
        MealSuggestion(
          id: 'm4',
          name: 'Protein Shake',
          mealType: MealType.snack,
          calories: 200,
          macros: const Macronutrients(
            proteinGrams: 25,
            carbsGrams: 15,
            fatsGrams: 5,
          ),
        ),
        MealSuggestion(
          id: 'm5',
          name: 'Salmon with Quinoa',
          mealType: MealType.dinner,
          calories: 650,
          macros: const Macronutrients(
            proteinGrams: 45,
            carbsGrams: 55,
            fatsGrams: 25,
          ),
        ),
      ],
      generatedAt: DateTime.now(),
    );
  }
}
