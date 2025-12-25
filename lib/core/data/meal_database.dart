import 'custom_meal_data.dart';

/// Database of meals with recipes, images, and nutritional info
class MealDatabase {
  // Custom meals created by users
  static final List<CustomMealData> _customMeals = [];
  
  static void addCustomMeal(CustomMealData meal) {
    _customMeals.add(meal);
  }
  
  static List<CustomMealData> getCustomMeals() => _customMeals;
  
  static List<CustomMealData> getSharedMeals() => _customMeals;

  static final Map<String, MealData> meals = {
    // Breakfast
    'protein_oatmeal': MealData(
      id: 'protein_oatmeal',
      name: 'Protein Oatmeal with Berries',
      imageUrl: 'https://images.unsplash.com/photo-1517673400267-0251440c45dc?w=800',
      calories: 450,
      protein: 30,
      carbs: 55,
      fats: 12,
      prepTime: 10,
      cookTime: 5,
      servings: 1,
      ingredients: [
        '1 cup rolled oats',
        '1 scoop vanilla protein powder',
        '1 cup almond milk',
        '1/2 cup mixed berries',
        '1 tbsp almond butter',
        '1 tsp honey',
        'Pinch of cinnamon',
      ],
      instructions: [
        'Bring almond milk to a boil in a small pot',
        'Add oats and reduce heat to medium-low',
        'Cook for 3-5 minutes, stirring occasionally',
        'Remove from heat and stir in protein powder',
        'Top with berries, almond butter, and honey',
        'Sprinkle with cinnamon and serve',
      ],
      tags: ['High Protein', 'Fiber Rich', 'Quick'],
    ),
    'greek_yogurt_parfait': MealData(
      id: 'greek_yogurt_parfait',
      name: 'Greek Yogurt Parfait',
      imageUrl: 'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=800',
      calories: 320,
      protein: 25,
      carbs: 35,
      fats: 8,
      prepTime: 5,
      cookTime: 0,
      servings: 1,
      ingredients: [
        '1.5 cups Greek yogurt (0% fat)',
        '1/2 cup granola',
        '1/2 cup mixed berries',
        '1 tbsp honey',
        '1 tbsp chia seeds',
        'Fresh mint for garnish',
      ],
      instructions: [
        'Layer half the yogurt in a glass or bowl',
        'Add half the granola and berries',
        'Repeat layers with remaining ingredients',
        'Drizzle honey on top',
        'Sprinkle with chia seeds',
        'Garnish with fresh mint',
      ],
      tags: ['High Protein', 'Probiotic', 'No Cook'],
    ),
    'avocado_toast': MealData(
      id: 'avocado_toast',
      name: 'Avocado Toast with Eggs',
      imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=800',
      calories: 420,
      protein: 18,
      carbs: 35,
      fats: 24,
      prepTime: 5,
      cookTime: 10,
      servings: 1,
      ingredients: [
        '2 slices whole grain bread',
        '1 ripe avocado',
        '2 eggs',
        'Salt and pepper to taste',
        'Red pepper flakes',
        'Fresh lemon juice',
        'Cherry tomatoes (optional)',
      ],
      instructions: [
        'Toast the bread until golden brown',
        'Mash avocado with lemon juice, salt, and pepper',
        'Spread avocado mixture on toast',
        'Fry or poach eggs to your preference',
        'Place eggs on top of avocado toast',
        'Season with red pepper flakes and serve',
      ],
      tags: ['Healthy Fats', 'Filling', 'Quick'],
    ),
    
    // Lunch
    'grilled_chicken_salad': MealData(
      id: 'grilled_chicken_salad',
      name: 'Grilled Chicken Caesar Salad',
      imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=800',
      calories: 480,
      protein: 42,
      carbs: 18,
      fats: 28,
      prepTime: 15,
      cookTime: 15,
      servings: 1,
      ingredients: [
        '6 oz chicken breast',
        '4 cups romaine lettuce',
        '1/4 cup parmesan cheese',
        '1/2 cup croutons',
        '3 tbsp Caesar dressing',
        '1 tbsp olive oil',
        'Salt and pepper',
      ],
      instructions: [
        'Season chicken with salt, pepper, and olive oil',
        'Grill chicken for 6-7 minutes per side',
        'Let chicken rest for 5 minutes, then slice',
        'Chop romaine lettuce and place in bowl',
        'Add croutons and parmesan cheese',
        'Top with sliced chicken and drizzle dressing',
      ],
      tags: ['High Protein', 'Low Carb', 'Keto Friendly'],
    ),
    'quinoa_bowl': MealData(
      id: 'quinoa_bowl',
      name: 'Mediterranean Quinoa Bowl',
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800',
      calories: 520,
      protein: 18,
      carbs: 62,
      fats: 22,
      prepTime: 10,
      cookTime: 20,
      servings: 1,
      ingredients: [
        '1 cup cooked quinoa',
        '1/2 cup chickpeas',
        '1/2 cucumber, diced',
        '1/2 cup cherry tomatoes',
        '1/4 cup feta cheese',
        '2 tbsp olive oil',
        '1 tbsp lemon juice',
        'Fresh herbs (parsley, mint)',
      ],
      instructions: [
        'Cook quinoa according to package directions',
        'Let quinoa cool slightly',
        'Combine cucumber, tomatoes, and chickpeas',
        'Mix olive oil and lemon juice for dressing',
        'Assemble bowl with quinoa as base',
        'Top with vegetables, feta, and herbs',
        'Drizzle with dressing',
      ],
      tags: ['Plant Based', 'Fiber Rich', 'Mediterranean'],
    ),
    'turkey_wrap': MealData(
      id: 'turkey_wrap',
      name: 'Turkey & Hummus Wrap',
      imageUrl: 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=800',
      calories: 420,
      protein: 32,
      carbs: 38,
      fats: 16,
      prepTime: 10,
      cookTime: 0,
      servings: 1,
      ingredients: [
        '1 large whole wheat tortilla',
        '4 oz sliced turkey breast',
        '3 tbsp hummus',
        '1/2 cup spinach',
        '1/4 cup shredded carrots',
        '1/4 avocado, sliced',
        'Salt and pepper',
      ],
      instructions: [
        'Spread hummus evenly on tortilla',
        'Layer turkey slices in the center',
        'Add spinach, carrots, and avocado',
        'Season with salt and pepper',
        'Fold in sides and roll tightly',
        'Cut in half diagonally and serve',
      ],
      tags: ['High Protein', 'Portable', 'No Cook'],
    ),
    
    // Dinner
    'salmon_vegetables': MealData(
      id: 'salmon_vegetables',
      name: 'Baked Salmon with Roasted Vegetables',
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=800',
      calories: 580,
      protein: 42,
      carbs: 28,
      fats: 32,
      prepTime: 15,
      cookTime: 25,
      servings: 1,
      ingredients: [
        '6 oz salmon fillet',
        '1 cup broccoli florets',
        '1 cup asparagus',
        '1/2 cup cherry tomatoes',
        '2 tbsp olive oil',
        '2 cloves garlic, minced',
        'Lemon slices',
        'Fresh dill',
        'Salt and pepper',
      ],
      instructions: [
        'Preheat oven to 400°F (200°C)',
        'Toss vegetables with olive oil, garlic, salt, and pepper',
        'Spread vegetables on a baking sheet',
        'Season salmon with salt, pepper, and dill',
        'Place salmon on top of vegetables',
        'Add lemon slices on salmon',
        'Bake for 20-25 minutes until salmon flakes easily',
      ],
      tags: ['Omega-3', 'Low Carb', 'One Pan'],
    ),
    'chicken_stir_fry': MealData(
      id: 'chicken_stir_fry',
      name: 'Chicken & Vegetable Stir Fry',
      imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=800',
      calories: 450,
      protein: 38,
      carbs: 32,
      fats: 18,
      prepTime: 15,
      cookTime: 15,
      servings: 1,
      ingredients: [
        '6 oz chicken breast, sliced',
        '1 cup mixed bell peppers',
        '1 cup broccoli',
        '1/2 cup snap peas',
        '2 tbsp soy sauce',
        '1 tbsp sesame oil',
        '1 tbsp ginger, minced',
        '2 cloves garlic',
        '1/2 cup brown rice',
      ],
      instructions: [
        'Cook brown rice according to package',
        'Heat sesame oil in a wok or large pan',
        'Stir fry chicken until golden, set aside',
        'Add garlic and ginger, cook 30 seconds',
        'Add vegetables and stir fry 3-4 minutes',
        'Return chicken to pan',
        'Add soy sauce and toss to combine',
        'Serve over brown rice',
      ],
      tags: ['High Protein', 'Quick', 'Asian Inspired'],
    ),
    'lean_beef_bowl': MealData(
      id: 'lean_beef_bowl',
      name: 'Lean Beef & Sweet Potato Bowl',
      imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=800',
      calories: 550,
      protein: 40,
      carbs: 45,
      fats: 20,
      prepTime: 10,
      cookTime: 30,
      servings: 1,
      ingredients: [
        '5 oz lean ground beef (93%)',
        '1 medium sweet potato',
        '1 cup kale',
        '1/4 avocado',
        '2 tbsp salsa',
        '1 tbsp olive oil',
        'Cumin, paprika, garlic powder',
        'Salt and pepper',
      ],
      instructions: [
        'Cube sweet potato and roast at 400°F for 25 min',
        'Season beef with cumin, paprika, garlic powder',
        'Cook beef in a pan until browned',
        'Massage kale with olive oil and salt',
        'Assemble bowl with sweet potato base',
        'Add beef, kale, and avocado',
        'Top with salsa and serve',
      ],
      tags: ['High Protein', 'Complex Carbs', 'Filling'],
    ),
    
    // Snacks
    'protein_shake': MealData(
      id: 'protein_shake',
      name: 'Chocolate Banana Protein Shake',
      imageUrl: 'https://images.unsplash.com/photo-1553530666-ba11a7da3888?w=800',
      calories: 280,
      protein: 30,
      carbs: 28,
      fats: 6,
      prepTime: 5,
      cookTime: 0,
      servings: 1,
      ingredients: [
        '1 scoop chocolate protein powder',
        '1 medium banana',
        '1 cup almond milk',
        '1 tbsp peanut butter',
        '1/2 cup ice',
        '1 tsp cocoa powder (optional)',
      ],
      instructions: [
        'Add almond milk to blender first',
        'Add banana, protein powder, and peanut butter',
        'Add ice and cocoa powder',
        'Blend until smooth',
        'Pour into glass and enjoy immediately',
      ],
      tags: ['Post Workout', 'Quick', 'High Protein'],
    ),
    'energy_balls': MealData(
      id: 'energy_balls',
      name: 'No-Bake Energy Balls',
      imageUrl: 'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=800',
      calories: 150,
      protein: 6,
      carbs: 18,
      fats: 8,
      prepTime: 15,
      cookTime: 0,
      servings: 4,
      ingredients: [
        '1 cup rolled oats',
        '1/2 cup peanut butter',
        '1/3 cup honey',
        '1/4 cup chocolate chips',
        '2 tbsp chia seeds',
        '1 tsp vanilla extract',
      ],
      instructions: [
        'Mix all ingredients in a large bowl',
        'Refrigerate for 30 minutes',
        'Roll into 12 balls',
        'Store in refrigerator for up to 1 week',
      ],
      tags: ['Meal Prep', 'No Cook', 'Energy Boost'],
    ),
    'cottage_cheese_fruit': MealData(
      id: 'cottage_cheese_fruit',
      name: 'Cottage Cheese with Fruit',
      imageUrl: 'https://images.unsplash.com/photo-1490474418585-ba9bad8fd0ea?w=800',
      calories: 200,
      protein: 20,
      carbs: 22,
      fats: 4,
      prepTime: 5,
      cookTime: 0,
      servings: 1,
      ingredients: [
        '1 cup low-fat cottage cheese',
        '1/2 cup pineapple chunks',
        '1/4 cup blueberries',
        '1 tbsp honey',
        '1 tbsp sliced almonds',
      ],
      instructions: [
        'Place cottage cheese in a bowl',
        'Top with pineapple and blueberries',
        'Drizzle with honey',
        'Sprinkle almonds on top',
        'Serve immediately',
      ],
      tags: ['High Protein', 'Quick', 'Refreshing'],
    ),
  };

  static MealData? getMeal(String id) {
    return meals[id];
  }

  static List<MealData> getMealsByTag(String tag) {
    return meals.values.where((m) => m.tags.contains(tag)).toList();
  }

  static List<MealData> getBreakfastMeals() {
    return [meals['protein_oatmeal']!, meals['greek_yogurt_parfait']!, meals['avocado_toast']!];
  }

  static List<MealData> getLunchMeals() {
    return [meals['grilled_chicken_salad']!, meals['quinoa_bowl']!, meals['turkey_wrap']!];
  }

  static List<MealData> getDinnerMeals() {
    return [meals['salmon_vegetables']!, meals['chicken_stir_fry']!, meals['lean_beef_bowl']!];
  }

  static List<MealData> getSnackMeals() {
    return [meals['protein_shake']!, meals['energy_balls']!, meals['cottage_cheese_fruit']!];
  }
}

class MealData {
  final String id;
  final String name;
  final String imageUrl;
  final int calories;
  final int protein;
  final int carbs;
  final int fats;
  final int prepTime;
  final int cookTime;
  final int servings;
  final List<String> ingredients;
  final List<String> instructions;
  final List<String> tags;

  const MealData({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.prepTime,
    required this.cookTime,
    required this.servings,
    required this.ingredients,
    required this.instructions,
    required this.tags,
  });

  int get totalTime => prepTime + cookTime;
}
