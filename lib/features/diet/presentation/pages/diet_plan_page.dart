import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/data/meal_database.dart';
import '../../../../core/data/custom_meal_data.dart';
import '../../../../core/data/user_data_store.dart';
import '../../../../core/entities/enums.dart';
import '../cubit/diet_plan_cubit.dart';
import 'create_meal_page.dart';
import 'food_search_page.dart';

class DietPlanPage extends StatefulWidget {
  const DietPlanPage({super.key});

  @override
  State<DietPlanPage> createState() => _DietPlanPageState();
}

class _DietPlanPageState extends State<DietPlanPage> {
  @override
  void initState() {
    super.initState();
    context.read<DietPlanCubit>().loadCurrentPlan('demo_user');
  }

  @override
  Widget build(BuildContext context) {
    final nutrition = UserDataStore.getCurrentUserNutrition();
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: _buildContent(nutrition),
        ),
      ),
    );
  }

  Widget _buildContent(UserNutritionData? nutrition) {
    // Use meal database directly for better data
    final breakfastMeals = MealDatabase.getBreakfastMeals();
    final lunchMeals = MealDatabase.getLunchMeals();
    final dinnerMeals = MealDatabase.getDinnerMeals();
    final snackMeals = MealDatabase.getSnackMeals();
    final customMeals = MealDatabase.getCustomMeals();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader().animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 24),
                _buildCalorieCard(nutrition)
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms)
                    .slideY(begin: 0.2),
                const SizedBox(height: 24),
                _buildMacrosCard(nutrition)
                    .animate()
                    .fadeIn(delay: 300.ms, duration: 500.ms),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),

        // Custom Meals Section (if any)
        if (customMeals.isNotEmpty)
          _buildCustomMealsSection(customMeals, 350),

        // Breakfast Section
        _buildMealSection('Breakfast', breakfastMeals, 400),

        // Lunch Section
        _buildMealSection('Lunch', lunchMeals, 500),

        // Dinner Section
        _buildMealSection('Dinner', dinnerMeals, 600),

        // Snacks Section
        _buildMealSection('Snacks', snackMeals, 700),

        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }

  SliverToBoxAdapter _buildCustomMealsSection(List<CustomMealData> meals, int delayMs) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Iconsax.star, color: AppColors.accentOrange, size: 20),
                const SizedBox(width: 8),
                Text(
                  'My Custom Meals',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ).animate().fadeIn(delay: Duration(milliseconds: delayMs)),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  return _buildCustomMealCard(meals[index])
                      .animate()
                      .fadeIn(
                        delay: Duration(milliseconds: delayMs + (index * 100)),
                        duration: 500.ms,
                      )
                      .slideX(begin: 0.2);
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomMealCard(CustomMealData meal) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accentOrange.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Custom meal header
          Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.accentOrange.withOpacity(0.3), AppColors.primaryStart.withOpacity(0.2)],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Iconsax.cake, color: AppColors.accentOrange, size: 36),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentOrange.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      meal.mealType,
                      style: const TextStyle(color: AppColors.accentOrange, fontSize: 11, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: Theme.of(context).textTheme.titleSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'by ${meal.createdBy}',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 11),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Iconsax.flash_1, size: 14, color: AppColors.accentOrange),
                    const SizedBox(width: 4),
                    Text(
                      '${meal.calories} kcal',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const Spacer(),
                    Text(
                      'P:${meal.protein}g',
                      style: TextStyle(color: AppColors.accentPink, fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nutrition Plan',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Fuel your fitness goals',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Row(
          children: [
            // Search Food Button
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FoodSearchPage()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Iconsax.search_normal, color: AppColors.accent),
              ),
            ),
            const SizedBox(width: 10),
            // Create Meal Button
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreateMealPage()),
                ).then((_) => setState(() {}));
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Iconsax.add, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Add Meal',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCalorieCard(UserNutritionData? nutrition) {
    final consumed = nutrition?.caloriesConsumedToday ?? 0;
    final target = nutrition?.dailyCalorieTarget ?? 2200;
    final remaining = target - consumed;
    final progress = consumed / target;

    return GlassCard(
      child: Column(
        children: [
          Row(
            children: [
              CircularPercentIndicator(
                radius: 60,
                lineWidth: 10,
                percent: progress.clamp(0.0, 1.0),
                center: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$consumed',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      'kcal',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                progressColor: AppColors.accentGreen,
                backgroundColor: AppColors.darkCardLight,
                circularStrokeCap: CircularStrokeCap.round,
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Calories',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    _buildCalorieRow('Target', '$target kcal', AppColors.accent),
                    const SizedBox(height: 8),
                    _buildCalorieRow(
                        'Consumed', '$consumed kcal', AppColors.accentGreen),
                    const SizedBox(height: 8),
                    _buildCalorieRow(
                        'Remaining', '$remaining kcal', AppColors.accentOrange),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalorieRow(String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const Spacer(),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textLight,
              ),
        ),
      ],
    );
  }

  Widget _buildMacrosCard(UserNutritionData? nutrition) {
    final proteinConsumed = nutrition?.proteinConsumed ?? 0;
    final proteinTarget = nutrition?.proteinTarget ?? 140;
    final carbsConsumed = nutrition?.carbsConsumed ?? 0;
    final carbsTarget = nutrition?.carbsTarget ?? 250;
    final fatsConsumed = nutrition?.fatsConsumed ?? 0;
    final fatsTarget = nutrition?.fatsTarget ?? 65;
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Macronutrients',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          _buildMacroBar('Protein', proteinConsumed, proteinTarget, AppColors.accentPink, Iconsax.milk),
          const SizedBox(height: 16),
          _buildMacroBar('Carbs', carbsConsumed, carbsTarget, AppColors.accentOrange, Iconsax.cake),
          const SizedBox(height: 16),
          _buildMacroBar('Fats', fatsConsumed, fatsTarget, AppColors.accent, Iconsax.drop),
        ],
      ),
    );
  }

  Widget _buildMacroBar(
    String label,
    int grams,
    int total,
    Color color,
    IconData icon,
  ) {
    final percent = grams / total;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textLight,
                        ),
                  ),
                  Text(
                    '${grams}g',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textLight,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearPercentIndicator(
                padding: EdgeInsets.zero,
                lineHeight: 8,
                percent: percent,
                backgroundColor: AppColors.darkCardLight,
                progressColor: color,
                barRadius: const Radius.circular(4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  SliverToBoxAdapter _buildMealSection(
      String title, List<MealData> meals, int delayMs) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ).animate().fadeIn(delay: Duration(milliseconds: delayMs)),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  return _buildMealCard(meals[index])
                      .animate()
                      .fadeIn(
                        delay: Duration(milliseconds: delayMs + (index * 100)),
                        duration: 500.ms,
                      )
                      .slideX(begin: 0.2);
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMealCard(MealData meal) {
    return GestureDetector(
      onTap: () => _showMealDetail(meal),
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal Image
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              child: CachedNetworkImage(
                imageUrl: meal.imageUrl,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.darkCardLight,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryStart,
                      strokeWidth: 2,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.darkCardLight,
                  child: const Icon(Iconsax.image, color: AppColors.textGrey),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.name,
                    style: Theme.of(context).textTheme.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Iconsax.flash_1,
                          size: 14, color: AppColors.accentOrange),
                      const SizedBox(width: 4),
                      Text(
                        '${meal.calories} kcal',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const Spacer(),
                      Icon(Iconsax.timer_1, size: 14, color: AppColors.accent),
                      const SizedBox(width: 4),
                      Text(
                        '${meal.totalTime} min',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMealDetail(MealData meal) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _MealDetailSheet(meal: meal),
    );
  }
}

class _MealDetailSheet extends StatelessWidget {
  final MealData meal;

  const _MealDetailSheet({required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textGrey.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Meal Image
                  CachedNetworkImage(
                    imageUrl: meal.imageUrl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and Tags
                        Text(
                          meal.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: meal.tags
                              .map((tag) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          AppColors.primaryStart.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      tag,
                                      style: const TextStyle(
                                        color: AppColors.primaryStart,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 24),

                        // Nutrition Info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildNutrientInfo(
                                context, 'Calories', '${meal.calories}', 'kcal'),
                            _buildNutrientInfo(
                                context, 'Protein', '${meal.protein}', 'g'),
                            _buildNutrientInfo(
                                context, 'Carbs', '${meal.carbs}', 'g'),
                            _buildNutrientInfo(
                                context, 'Fats', '${meal.fats}', 'g'),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Time Info
                        Row(
                          children: [
                            _buildTimeChip(
                                Iconsax.timer_1, 'Prep: ${meal.prepTime} min'),
                            const SizedBox(width: 12),
                            _buildTimeChip(
                                Iconsax.timer_start, 'Cook: ${meal.cookTime} min'),
                            const SizedBox(width: 12),
                            _buildTimeChip(
                                Iconsax.people, '${meal.servings} serving'),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Ingredients
                        Text(
                          'Ingredients',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        ...meal.ingredients.map((ingredient) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: AppColors.accentGreen,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    ingredient,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            )),
                        const SizedBox(height: 24),

                        // Instructions
                        Text(
                          'Instructions',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        ...meal.instructions.asMap().entries.map((entry) {
                          final index = entry.key;
                          final instruction = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${index + 1}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      instruction,
                                      style:
                                          Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientInfo(
      BuildContext context, String label, String value, String unit) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          unit,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textGrey,
              ),
        ),
      ],
    );
  }

  Widget _buildTimeChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.darkCardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.accent),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.textLight,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
