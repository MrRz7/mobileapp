import 'package:equatable/equatable.dart';

/// Macronutrient values in grams
class Macronutrients extends Equatable {
  final int proteinGrams;
  final int carbsGrams;
  final int fatsGrams;
  
  const Macronutrients({
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatsGrams,
  });
  
  /// Total calories from macros (protein: 4cal/g, carbs: 4cal/g, fat: 9cal/g)
  int get totalCalories => 
    (proteinGrams * 4) + (carbsGrams * 4) + (fatsGrams * 9);
  
  Macronutrients copyWith({
    int? proteinGrams,
    int? carbsGrams,
    int? fatsGrams,
  }) {
    return Macronutrients(
      proteinGrams: proteinGrams ?? this.proteinGrams,
      carbsGrams: carbsGrams ?? this.carbsGrams,
      fatsGrams: fatsGrams ?? this.fatsGrams,
    );
  }
  
  @override
  List<Object?> get props => [proteinGrams, carbsGrams, fatsGrams];
}
