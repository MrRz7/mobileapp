import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/core/entities/enums.dart';
import 'package:adaptive_fitness_coach/core/constants/app_constants.dart';
import 'package:adaptive_fitness_coach/features/diet/domain/usecases/calculate_macros_usecase.dart';
import 'package:adaptive_fitness_coach/features/diet/domain/usecases/generate_diet_plan_usecase.dart';

void main() {
  group('Macronutrient Calculation', () {
    /// **Feature: adaptive-fitness-coach, Property 15: Macronutrient Split by Goal**
    /// **Validates: Requirements 7.1, 7.2, 7.3, 7.4**
    test('should have correct macro percentages for each goal', () {
      for (final goal in FitnessGoal.values) {
        final percentages = CalculateMacrosUseCase.getMacroPercentages(goal);
        
        // Verify sum equals 100
        final sum = percentages['protein']! + 
                    percentages['carbs']! + 
                    percentages['fats']!;
        expect(sum, equals(100),
          reason: 'Macro percentages for $goal should sum to 100');
        
        // Verify correct percentages for each goal
        switch (goal) {
          case FitnessGoal.loseWeight:
            expect(percentages['protein'], equals(40));
            expect(percentages['carbs'], equals(30));
            expect(percentages['fats'], equals(30));
            break;
          case FitnessGoal.gainMuscle:
            expect(percentages['protein'], equals(30));
            expect(percentages['carbs'], equals(45));
            expect(percentages['fats'], equals(25));
            break;
          case FitnessGoal.maintain:
            expect(percentages['protein'], equals(30));
            expect(percentages['carbs'], equals(40));
            expect(percentages['fats'], equals(30));
            break;
        }
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 16: Macronutrient Gram Calculation**
    /// **Validates: Requirements 7.1**
    test('should calculate macro grams correctly for any calories and goal', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final dailyCalories = 1200 + random.nextInt(1800); // 1200-3000 cal
        final goal = FitnessGoal.values[random.nextInt(FitnessGoal.values.length)];
        
        final macros = CalculateMacrosUseCase.calculateGrams(dailyCalories, goal);
        final percentages = CalculateMacrosUseCase.getMacroPercentages(goal);
        
        // Calculate expected grams
        final proteinCalories = dailyCalories * percentages['protein']! / 100;
        final carbsCalories = dailyCalories * percentages['carbs']! / 100;
        final fatsCalories = dailyCalories * percentages['fats']! / 100;
        
        final expectedProtein = (proteinCalories / AppConstants.caloriesPerGramProtein).round();
        final expectedCarbs = (carbsCalories / AppConstants.caloriesPerGramCarbs).round();
        final expectedFats = (fatsCalories / AppConstants.caloriesPerGramFat).round();
        
        expect(macros.proteinGrams, equals(expectedProtein),
          reason: 'Protein grams for $dailyCalories cal, $goal');
        expect(macros.carbsGrams, equals(expectedCarbs),
          reason: 'Carbs grams for $dailyCalories cal, $goal');
        expect(macros.fatsGrams, equals(expectedFats),
          reason: 'Fats grams for $dailyCalories cal, $goal');
      }
    });

    test('should validate all goals have percentages summing to 100', () {
      for (final goal in FitnessGoal.values) {
        expect(CalculateMacrosUseCase.validatePercentages(goal), isTrue,
          reason: 'Percentages for $goal should sum to 100');
      }
    });
  });

  group('Diet Plan Generation', () {
    /// **Feature: adaptive-fitness-coach, Property 17: Meal Suggestions Cover Macro Targets**
    /// **Validates: Requirements 7.5**
    test('should generate meal suggestions within 10% of daily target', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final dailyCalories = 1200 + random.nextInt(1800); // 1200-3000 cal
        final goal = FitnessGoal.values[random.nextInt(FitnessGoal.values.length)];
        
        final plan = GenerateDietPlanUseCase.generatePlan(
          'user-$i',
          dailyCalories,
          goal,
        );
        
        // Calculate total meal calories
        final totalMealCalories = plan.mealSuggestions
            .fold(0, (sum, meal) => sum + meal.calories);
        
        // Check within 10% tolerance
        final tolerance = dailyCalories * AppConstants.mealCalorieTolerance;
        final difference = (totalMealCalories - dailyCalories).abs();
        
        expect(difference, lessThanOrEqualTo(tolerance),
          reason: 'Meal calories ($totalMealCalories) should be within 10% of target ($dailyCalories)');
        
        // Also verify using the built-in validation
        expect(GenerateDietPlanUseCase.validateMealCoverage(plan), isTrue,
          reason: 'Plan should pass meal coverage validation');
      }
    });

    test('should include all meal types', () {
      final plan = GenerateDietPlanUseCase.generatePlan(
        'test-user',
        2000,
        FitnessGoal.maintain,
      );
      
      final mealTypes = plan.mealSuggestions.map((m) => m.mealType).toSet();
      
      expect(mealTypes.contains(MealType.breakfast), isTrue);
      expect(mealTypes.contains(MealType.lunch), isTrue);
      expect(mealTypes.contains(MealType.dinner), isTrue);
      expect(mealTypes.contains(MealType.snack), isTrue);
    });
  });
}
