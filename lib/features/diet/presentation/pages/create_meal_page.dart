import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/data/meal_database.dart';
import '../../../../core/data/custom_meal_data.dart';
import '../../../../core/data/user_data_store.dart';
import '../../../../core/data/food_database.dart';

class CreateMealPage extends StatefulWidget {
  const CreateMealPage({super.key});

  @override
  State<CreateMealPage> createState() => _CreateMealPageState();
}

class _CreateMealPageState extends State<CreateMealPage> {
  final _nameController = TextEditingController();
  final _ingredientController = TextEditingController();
  final List<IngredientItem> _ingredients = [];
  String _selectedMealType = 'Breakfast';
  List<FoodItem> _suggestions = [];
  bool _showSuggestions = false;
  
  int _totalCalories = 0;
  int _totalProtein = 0;
  int _totalCarbs = 0;
  int _totalFats = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _ingredientController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() {
        _suggestions = [];
        _showSuggestions = false;
      });
      return;
    }
    
    final results = FoodDatabase.search(query);
    setState(() {
      _suggestions = results.take(6).toList();
      _showSuggestions = results.isNotEmpty;
    });
  }

  void _selectFood(FoodItem food) {
    setState(() {
      _showSuggestions = false;
      _ingredientController.clear();
    });
    _showAmountSheet(food);
  }

  void _addCustomIngredient() {
    if (_ingredientController.text.isEmpty) return;
    final query = _ingredientController.text.toLowerCase();
    final results = FoodDatabase.search(query);
    
    if (results.isNotEmpty) {
      _selectFood(results.first);
    } else {
      _showCustomAmountSheet(_ingredientController.text);
    }
  }


  void _showAmountSheet(FoodItem food) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _SmartIngredientSheet(
        food: food,
        onAdd: (ingredient) {
          setState(() {
            _ingredients.add(ingredient);
            _calculateNutrition();
          });
        },
      ),
    );
  }

  void _showCustomAmountSheet(String name) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _CustomIngredientSheet(
        ingredientName: name,
        onAdd: (ingredient) {
          setState(() {
            _ingredients.add(ingredient);
            _calculateNutrition();
            _ingredientController.clear();
          });
        },
      ),
    );
  }

  void _removeIngredient(int index) {
    setState(() {
      _ingredients.removeAt(index);
      _calculateNutrition();
    });
  }

  void _calculateNutrition() {
    _totalCalories = 0;
    _totalProtein = 0;
    _totalCarbs = 0;
    _totalFats = 0;
    for (final ingredient in _ingredients) {
      _totalCalories += ingredient.calories;
      _totalProtein += ingredient.protein;
      _totalCarbs += ingredient.carbs;
      _totalFats += ingredient.fats;
    }
  }

  void _saveMeal() {
    if (_nameController.text.isEmpty || _ingredients.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please add a name and at least one ingredient'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    
    final meal = CustomMealData(
      name: _nameController.text,
      mealType: _selectedMealType,
      ingredients: _ingredients,
      calories: _totalCalories,
      protein: _totalProtein,
      carbs: _totalCarbs,
      fats: _totalFats,
      createdBy: UserDataStore.getCurrentUserProfile()?.displayName ?? 'User',
      createdAt: DateTime.now(),
    );
    
    MealDatabase.addCustomMeal(meal);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Iconsax.tick_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Meal saved successfully!'),
          ],
        ),
        backgroundColor: AppColors.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    Navigator.pop(context);
  }

  void _shareMeal() {
    if (_nameController.text.isEmpty || _ingredients.isEmpty) return;
    final ingredientsList = _ingredients.map((i) => '• ${i.name} (${i.amount}${i.unit})').join('\n');
    final shareText = '''
🍽️ ${_nameController.text}

📊 Nutrition Facts:
• Calories: $_totalCalories kcal
• Protein: ${_totalProtein}g
• Carbs: ${_totalCarbs}g
• Fats: ${_totalFats}g

🥗 Ingredients:
$ingredientsList

Created with Adaptive Fitness Coach 💪
''';
    Share.share(shareText, subject: 'Check out my healthy meal!');
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: GestureDetector(
            onTap: () => setState(() => _showSuggestions = false),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader().animate().fadeIn(duration: 500.ms),
                        const SizedBox(height: 24),
                        _buildMealNameCard().animate().fadeIn(delay: 100.ms, duration: 500.ms),
                        const SizedBox(height: 16),
                        _buildMealTypeSelector().animate().fadeIn(delay: 150.ms, duration: 500.ms),
                        const SizedBox(height: 16),
                        _buildNutritionSummary().animate().fadeIn(delay: 200.ms, duration: 500.ms),
                        const SizedBox(height: 16),
                        _buildSmartSearchCard().animate().fadeIn(delay: 250.ms, duration: 500.ms),
                        const SizedBox(height: 16),
                        _buildIngredientsList().animate().fadeIn(delay: 300.ms, duration: 500.ms),
                        const SizedBox(height: 24),
                        _buildActionButtons().animate().fadeIn(delay: 350.ms, duration: 500.ms),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Iconsax.arrow_left, color: AppColors.textLight),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create Meal', style: Theme.of(context).textTheme.headlineMedium),
              Text('Search any food - auto nutrition!', style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        IconButton(
          onPressed: _ingredients.isNotEmpty ? _shareMeal : null,
          icon: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: _ingredients.isNotEmpty ? AppColors.primaryGradient : null,
              color: _ingredients.isEmpty ? AppColors.darkCard : null,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Iconsax.share, color: _ingredients.isNotEmpty ? Colors.white : AppColors.textGrey, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildMealNameCard() {
    return GlassCard(
      child: TextField(
        controller: _nameController,
        style: const TextStyle(color: AppColors.textLight, fontSize: 18),
        decoration: const InputDecoration(
          hintText: 'Meal name (e.g., Protein Bowl)',
          hintStyle: TextStyle(color: AppColors.textGrey),
          border: InputBorder.none,
          prefixIcon: Icon(Iconsax.edit_2, color: AppColors.primaryStart),
        ),
      ),
    );
  }

  Widget _buildMealTypeSelector() {
    final types = ['Breakfast', 'Lunch', 'Dinner', 'Snack'];
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: types.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedMealType == types[index];
          return GestureDetector(
            onTap: () => setState(() => _selectedMealType = types[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.darkCard,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Center(
                child: Text(
                  types[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textGrey,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildNutritionSummary() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.chart_2, color: AppColors.accentGreen),
              const SizedBox(width: 12),
              Text('Nutrition Summary', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildNutrientBox('Calories', '$_totalCalories', 'kcal', AppColors.accentOrange)),
              const SizedBox(width: 8),
              Expanded(child: _buildNutrientBox('Protein', '$_totalProtein', 'g', AppColors.accentPink)),
              const SizedBox(width: 8),
              Expanded(child: _buildNutrientBox('Carbs', '$_totalCarbs', 'g', AppColors.accent)),
              const SizedBox(width: 8),
              Expanded(child: _buildNutrientBox('Fats', '$_totalFats', 'g', AppColors.accentGreen)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientBox(String label, String value, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
          Text(unit, style: TextStyle(color: color.withOpacity(0.7), fontSize: 12)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSmartSearchCard() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.search_normal, color: AppColors.primaryStart),
              const SizedBox(width: 12),
              Text('Search Food', style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${FoodDatabase.foods.length}+ foods',
                  style: const TextStyle(color: AppColors.accentGreen, fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ingredientController,
                  style: const TextStyle(color: AppColors.textLight),
                  onChanged: _onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Type pizza, chocolate, chicken...',
                    hintStyle: const TextStyle(color: AppColors.textGrey),
                    filled: true,
                    fillColor: AppColors.darkCardLight,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    suffixIcon: _ingredientController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Iconsax.close_circle, color: AppColors.textGrey, size: 20),
                            onPressed: () {
                              _ingredientController.clear();
                              setState(() {
                                _suggestions = [];
                                _showSuggestions = false;
                              });
                            },
                          )
                        : null,
                  ),
                  onSubmitted: (_) => _addCustomIngredient(),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: _addCustomIngredient,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Iconsax.add, color: Colors.white),
                ),
              ),
            ],
          ),
          if (_showSuggestions && _suggestions.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.darkCardLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: _suggestions.map((food) => _buildSuggestionItem(food)).toList(),
              ),
            ),
          ],
          const SizedBox(height: 12),
          _buildQuickAddSection(),
        ],
      ),
    );
  }


  Widget _buildSuggestionItem(FoodItem food) {
    final healthColor = food.isHealthy ? AppColors.accentGreen : AppColors.accentOrange;
    return InkWell(
      onTap: () => _selectFood(food),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: healthColor.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
              child: Center(
                child: Text('${food.healthRating}', style: TextStyle(color: healthColor, fontWeight: FontWeight.bold, fontSize: 14)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(food.name, style: const TextStyle(color: AppColors.textLight, fontWeight: FontWeight.w500)),
                  Text('${food.calories} kcal • P:${food.protein}g C:${food.carbs}g F:${food.fats}g',
                      style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: healthColor.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
              child: Text(food.isHealthy ? '✓' : '!', style: TextStyle(color: healthColor, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddSection() {
    final quickFoods = ['Pizza', 'Chicken breast', 'Rice', 'Eggs', 'Banana', 'Chocolate', 'Oatmeal', 'Salmon'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: quickFoods.map((name) {
        final food = FoodDatabase.foods[name.toLowerCase()];
        final healthColor = food?.isHealthy == true ? AppColors.accentGreen : AppColors.accentOrange;
        return GestureDetector(
          onTap: () {
            if (food != null) {
              _selectFood(food);
            } else {
              _ingredientController.text = name;
              _addCustomIngredient();
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: healthColor.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Iconsax.add, size: 14, color: healthColor),
                const SizedBox(width: 4),
                Text(name, style: TextStyle(color: AppColors.textLight, fontSize: 12)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildIngredientsList() {
    if (_ingredients.isEmpty) {
      return GlassCard(
        child: Center(
          child: Column(
            children: [
              Icon(Iconsax.box_1, size: 48, color: AppColors.textGrey.withOpacity(0.5)),
              const SizedBox(height: 12),
              Text('No ingredients added yet', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text('Search and add foods above', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      );
    }
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.menu_board, color: AppColors.accent),
              const SizedBox(width: 12),
              Text('Ingredients (${_ingredients.length})', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          ..._ingredients.asMap().entries.map((entry) => _buildIngredientItem(entry.value, entry.key)),
        ],
      ),
    );
  }


  Widget _buildIngredientItem(IngredientItem ingredient, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.darkCardLight, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.accentGreen.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
            child: const Icon(Iconsax.milk, color: AppColors.accentGreen, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ingredient.name, style: const TextStyle(color: AppColors.textLight, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('${ingredient.amount.toStringAsFixed(0)}${ingredient.unit} • ${ingredient.calories} kcal',
                    style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('P: ${ingredient.protein}g', style: const TextStyle(color: AppColors.accentPink, fontSize: 11)),
              Text('C: ${ingredient.carbs}g', style: const TextStyle(color: AppColors.accent, fontSize: 11)),
              Text('F: ${ingredient.fats}g', style: const TextStyle(color: AppColors.accentGreen, fontSize: 11)),
            ],
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _removeIngredient(index),
            child: const Icon(Iconsax.close_circle, color: AppColors.accentPink, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _ingredients.isNotEmpty ? _shareMeal : null,
            icon: const Icon(Iconsax.share),
            label: const Text('Share'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryStart,
              side: BorderSide(color: AppColors.primaryStart.withOpacity(0.5)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(flex: 2, child: GradientButton(text: 'Save Meal', icon: Iconsax.tick_circle, onPressed: _saveMeal)),
      ],
    );
  }
}


/// Smart ingredient sheet that auto-fills nutrition from FoodDatabase
class _SmartIngredientSheet extends StatefulWidget {
  final FoodItem food;
  final Function(IngredientItem) onAdd;

  const _SmartIngredientSheet({required this.food, required this.onAdd});

  @override
  State<_SmartIngredientSheet> createState() => _SmartIngredientSheetState();
}

class _SmartIngredientSheetState extends State<_SmartIngredientSheet> {
  double _servings = 1.0;

  Map<String, int> get _nutrition => {
        'calories': (widget.food.calories * _servings).round(),
        'protein': (widget.food.protein * _servings).round(),
        'carbs': (widget.food.carbs * _servings).round(),
        'fats': (widget.food.fats * _servings).round(),
      };

  @override
  Widget build(BuildContext context) {
    final healthColor = widget.food.isHealthy ? AppColors.accentGreen : AppColors.accentOrange;
    final nutrition = _nutrition;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.textGrey.withOpacity(0.3), borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          
          // Food header with health rating
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(color: healthColor.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${widget.food.healthRating}', style: TextStyle(color: healthColor, fontWeight: FontWeight.bold, fontSize: 20)),
                    Text('/10', style: TextStyle(color: healthColor.withOpacity(0.7), fontSize: 10)),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.food.name, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: healthColor.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                          child: Text(widget.food.isHealthy ? 'Healthy' : 'Limit intake', style: TextStyle(color: healthColor, fontSize: 11, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(width: 8),
                        Text(widget.food.category, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Health note
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: healthColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Icon(widget.food.isHealthy ? Iconsax.tick_circle : Iconsax.warning_2, color: healthColor, size: 18),
                const SizedBox(width: 10),
                Expanded(child: Text(widget.food.healthNote, style: TextStyle(color: healthColor, fontSize: 12))),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          // Servings slider
          Row(
            children: [
              const Icon(Iconsax.weight, color: AppColors.primaryStart),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Servings', style: TextStyle(color: AppColors.textLight)),
                        Text('${_servings.toStringAsFixed(1)}x', style: const TextStyle(color: AppColors.primaryStart, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Slider(
                      value: _servings,
                      min: 0.5,
                      max: 5.0,
                      divisions: 18,
                      activeColor: AppColors.primaryStart,
                      inactiveColor: AppColors.darkCardLight,
                      onChanged: (value) => setState(() => _servings = value),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Nutrition preview
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.darkCardLight, borderRadius: BorderRadius.circular(16)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNutrientPreview('Cal', '${nutrition['calories']}', AppColors.accentOrange),
                _buildNutrientPreview('Protein', '${nutrition['protein']}g', AppColors.accentPink),
                _buildNutrientPreview('Carbs', '${nutrition['carbs']}g', AppColors.accent),
                _buildNutrientPreview('Fats', '${nutrition['fats']}g', AppColors.accentGreen),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          // Ingredients list
          if (widget.food.ingredients.isNotEmpty) ...[
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Ingredients:', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.food.ingredients.take(6).map((ing) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: AppColors.darkCard, borderRadius: BorderRadius.circular(12)),
                child: Text(ing, style: const TextStyle(color: AppColors.textLight, fontSize: 11)),
              )).toList(),
            ),
            const SizedBox(height: 16),
          ],
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onAdd(IngredientItem(
                  name: widget.food.name,
                  amount: _servings * 100,
                  unit: 'g',
                  calories: nutrition['calories']!,
                  protein: nutrition['protein']!,
                  carbs: nutrition['carbs']!,
                  fats: nutrition['fats']!,
                ));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentGreen,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Add to Meal', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientPreview(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
      ],
    );
  }
}


/// Custom ingredient sheet for foods not in database
class _CustomIngredientSheet extends StatefulWidget {
  final String ingredientName;
  final Function(IngredientItem) onAdd;

  const _CustomIngredientSheet({required this.ingredientName, required this.onAdd});

  @override
  State<_CustomIngredientSheet> createState() => _CustomIngredientSheetState();
}

class _CustomIngredientSheetState extends State<_CustomIngredientSheet> {
  double _amount = 100;
  String _unit = 'g';
  int _calories = 100;
  int _protein = 5;
  int _carbs = 15;
  int _fats = 3;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.textGrey.withOpacity(0.3), borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.accentOrange.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Iconsax.edit, color: AppColors.accentOrange),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.ingredientName, style: Theme.of(context).textTheme.titleLarge),
                      const Text('Custom food - enter nutrition', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Amount
            _buildSliderRow('Amount', _amount, 10, 500, (v) => setState(() => _amount = v), '${_amount.toStringAsFixed(0)}$_unit'),
            const SizedBox(height: 12),
            
            // Unit selector
            Row(
              children: ['g', 'ml', 'oz', 'cup'].map((unit) {
                final isSelected = _unit == unit;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _unit = unit),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        gradient: isSelected ? AppColors.primaryGradient : null,
                        color: isSelected ? null : AppColors.darkCardLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(child: Text(unit, style: TextStyle(color: isSelected ? Colors.white : AppColors.textGrey, fontSize: 13))),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            
            const Align(alignment: Alignment.centerLeft, child: Text('Nutrition (per serving):', style: TextStyle(color: AppColors.textGrey, fontSize: 12))),
            const SizedBox(height: 12),
            
            _buildSliderRow('Calories', _calories.toDouble(), 0, 1000, (v) => setState(() => _calories = v.round()), '$_calories kcal', AppColors.accentOrange),
            _buildSliderRow('Protein', _protein.toDouble(), 0, 100, (v) => setState(() => _protein = v.round()), '${_protein}g', AppColors.accentPink),
            _buildSliderRow('Carbs', _carbs.toDouble(), 0, 150, (v) => setState(() => _carbs = v.round()), '${_carbs}g', AppColors.accent),
            _buildSliderRow('Fats', _fats.toDouble(), 0, 100, (v) => setState(() => _fats = v.round()), '${_fats}g', AppColors.accentGreen),
            
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  widget.onAdd(IngredientItem(
                    name: widget.ingredientName,
                    amount: _amount,
                    unit: _unit,
                    calories: _calories,
                    protein: _protein,
                    carbs: _carbs,
                    fats: _fats,
                  ));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentGreen,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Add to Meal', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderRow(String label, double value, double min, double max, Function(double) onChanged, String display, [Color? color]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text(label, style: TextStyle(color: color ?? AppColors.textLight, fontSize: 13))),
          Expanded(
            child: Slider(
              value: value,
              min: min,
              max: max,
              activeColor: color ?? AppColors.primaryStart,
              inactiveColor: AppColors.darkCardLight,
              onChanged: onChanged,
            ),
          ),
          SizedBox(width: 60, child: Text(display, style: TextStyle(color: color ?? AppColors.primaryStart, fontWeight: FontWeight.w600, fontSize: 13), textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}
