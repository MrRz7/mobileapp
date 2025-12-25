import 'package:equatable/equatable.dart';
import 'macronutrients.dart';
import 'meal_suggestion.dart';

/// A diet plan with daily calorie and macro targets
class DietPlan extends Equatable {
  final String id;
  final String userId;
  final int dailyCalories;
  final Macronutrients macros;
  final List<MealSuggestion> mealSuggestions;
  final DateTime generatedAt;
  
  const DietPlan({
    required this.id,
    required this.userId,
    required this.dailyCalories,
    required this.macros,
    required this.mealSuggestions,
    required this.generatedAt,
  });
  
  /// Total calories from all meal suggestions
  int get totalMealCalories => 
    mealSuggestions.fold(0, (sum, meal) => sum + meal.calories);
  
  /// Check if meal suggestions are within 10% of daily target
  bool get mealsWithinTarget {
    final tolerance = dailyCalories * 0.10;
    final diff = (totalMealCalories - dailyCalories).abs();
    return diff <= tolerance;
  }
  
  DietPlan copyWith({
    String? id,
    String? userId,
    int? dailyCalories,
    Macronutrients? macros,
    List<MealSuggestion>? mealSuggestions,
    DateTime? generatedAt,
  }) {
    return DietPlan(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      dailyCalories: dailyCalories ?? this.dailyCalories,
      macros: macros ?? this.macros,
      mealSuggestions: mealSuggestions ?? this.mealSuggestions,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
  
  @override
  List<Object?> get props => [
    id, 
    userId, 
    dailyCalories, 
    macros, 
    mealSuggestions, 
    generatedAt,
  ];
}
