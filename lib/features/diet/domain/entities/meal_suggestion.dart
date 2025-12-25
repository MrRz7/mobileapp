import 'package:equatable/equatable.dart';
import '../../../../core/entities/enums.dart';
import 'macronutrients.dart';

/// A meal suggestion with nutritional information
class MealSuggestion extends Equatable {
  final String id;
  final MealType mealType;
  final String name;
  final int calories;
  final Macronutrients macros;
  
  const MealSuggestion({
    required this.id,
    required this.mealType,
    required this.name,
    required this.calories,
    required this.macros,
  });
  
  MealSuggestion copyWith({
    String? id,
    MealType? mealType,
    String? name,
    int? calories,
    Macronutrients? macros,
  }) {
    return MealSuggestion(
      id: id ?? this.id,
      mealType: mealType ?? this.mealType,
      name: name ?? this.name,
      calories: calories ?? this.calories,
      macros: macros ?? this.macros,
    );
  }
  
  @override
  List<Object?> get props => [id, mealType, name, calories, macros];
}
