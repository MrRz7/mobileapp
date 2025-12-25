import '../../../../core/entities/enums.dart';
import '../../domain/entities/diet_plan.dart';
import '../../domain/entities/macronutrients.dart';
import '../../domain/entities/meal_suggestion.dart';

/// Data Transfer Object for DietPlan entity
class DietPlanDto {
  final String id;
  final String userId;
  final int dailyCalories;
  final Map<String, int> macros;
  final List<Map<String, dynamic>> mealSuggestions;
  final String generatedAt;
  
  DietPlanDto({
    required this.id,
    required this.userId,
    required this.dailyCalories,
    required this.macros,
    required this.mealSuggestions,
    required this.generatedAt,
  });
  
  factory DietPlanDto.fromJson(Map<String, dynamic> json) {
    return DietPlanDto(
      id: json['id'] as String,
      userId: json['userId'] as String,
      dailyCalories: json['dailyCalories'] as int,
      macros: Map<String, int>.from(json['macros'] as Map),
      mealSuggestions: (json['mealSuggestions'] as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList(),
      generatedAt: json['generatedAt'] as String,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'dailyCalories': dailyCalories,
      'macros': macros,
      'mealSuggestions': mealSuggestions,
      'generatedAt': generatedAt,
    };
  }
  
  DietPlan toEntity() {
    return DietPlan(
      id: id,
      userId: userId,
      dailyCalories: dailyCalories,
      macros: Macronutrients(
        proteinGrams: macros['protein'] ?? 0,
        carbsGrams: macros['carbs'] ?? 0,
        fatsGrams: macros['fats'] ?? 0,
      ),
      mealSuggestions: mealSuggestions.map(_parseMealSuggestion).toList(),
      generatedAt: DateTime.parse(generatedAt),
    );
  }
  
  static DietPlanDto fromEntity(DietPlan plan) {
    return DietPlanDto(
      id: plan.id,
      userId: plan.userId,
      dailyCalories: plan.dailyCalories,
      macros: {
        'protein': plan.macros.proteinGrams,
        'carbs': plan.macros.carbsGrams,
        'fats': plan.macros.fatsGrams,
      },
      mealSuggestions: plan.mealSuggestions
          .map(_serializeMealSuggestion)
          .toList(),
      generatedAt: plan.generatedAt.toIso8601String(),
    );
  }
  
  static MealSuggestion _parseMealSuggestion(Map<String, dynamic> json) {
    final macrosJson = json['macros'] as Map<String, dynamic>;
    return MealSuggestion(
      id: json['id'] as String,
      mealType: MealType.values.firstWhere(
        (e) => e.name == json['mealType'],
      ),
      name: json['name'] as String,
      calories: json['calories'] as int,
      macros: Macronutrients(
        proteinGrams: macrosJson['protein'] as int,
        carbsGrams: macrosJson['carbs'] as int,
        fatsGrams: macrosJson['fats'] as int,
      ),
    );
  }
  
  static Map<String, dynamic> _serializeMealSuggestion(MealSuggestion meal) {
    return {
      'id': meal.id,
      'mealType': meal.mealType.name,
      'name': meal.name,
      'calories': meal.calories,
      'macros': {
        'protein': meal.macros.proteinGrams,
        'carbs': meal.macros.carbsGrams,
        'fats': meal.macros.fatsGrams,
      },
    };
  }
}
