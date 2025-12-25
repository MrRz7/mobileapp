/// Data class for custom meal ingredients
class IngredientItem {
  final String name;
  final double amount;
  final String unit;
  final int calories;
  final int protein;
  final int carbs;
  final int fats;

  IngredientItem({
    required this.name,
    required this.amount,
    required this.unit,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
  });
}

/// Data class for custom meals created by users
class CustomMealData {
  final String name;
  final String mealType;
  final List<IngredientItem> ingredients;
  final int calories;
  final int protein;
  final int carbs;
  final int fats;
  final String createdBy;
  final DateTime createdAt;

  CustomMealData({
    required this.name,
    required this.mealType,
    required this.ingredients,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.createdBy,
    required this.createdAt,
  });
}
