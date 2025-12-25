import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/data/food_database.dart';

class FoodSearchPage extends StatefulWidget {
  const FoodSearchPage({super.key});

  @override
  State<FoodSearchPage> createState() => _FoodSearchPageState();
}

class _FoodSearchPageState extends State<FoodSearchPage> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<FoodItem> _searchResults = [];
  bool _showHealthyOnly = false;

  @override
  void initState() {
    super.initState();
    _searchResults = FoodDatabase.foods.values.toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    setState(() {
      var results = FoodDatabase.search(query);
      
      if (_selectedCategory != 'All') {
        results = results.where((f) => f.category == _selectedCategory).toList();
      }
      
      if (_showHealthyOnly) {
        results = results.where((f) => f.isHealthy).toList();
      }
      
      _searchResults = results;
    });
  }

  void _filterByCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _performSearch(_searchController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader().animate().fadeIn(duration: 400.ms),
              const SizedBox(height: 16),
              _buildSearchBar().animate().fadeIn(delay: 100.ms, duration: 400.ms),
              const SizedBox(height: 12),
              _buildCategoryFilter().animate().fadeIn(delay: 150.ms, duration: 400.ms),
              const SizedBox(height: 8),
              _buildHealthyToggle().animate().fadeIn(delay: 200.ms, duration: 400.ms),
              const SizedBox(height: 16),
              Expanded(
                child: _buildSearchResults(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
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
                Text('Food Search', style: Theme.of(context).textTheme.headlineMedium),
                Text('Find nutrition info for any food', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_searchResults.length} foods',
              style: const TextStyle(color: AppColors.accentGreen, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: AppColors.textLight),
        onChanged: _performSearch,
        decoration: InputDecoration(
          hintText: 'Search pizza, chocolate, chicken...',
          hintStyle: const TextStyle(color: AppColors.textGrey),
          prefixIcon: const Icon(Iconsax.search_normal, color: AppColors.primaryStart),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Iconsax.close_circle, color: AppColors.textGrey),
                  onPressed: () {
                    _searchController.clear();
                    _performSearch('');
                  },
                )
              : null,
          filled: true,
          fillColor: AppColors.darkCard,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final categories = ['All', ...FoodDatabase.categories];
    
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategory == category;
          
          return GestureDetector(
            onTap: () => _filterByCategory(category),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.darkCard,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textGrey,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHealthyToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _showHealthyOnly = !_showHealthyOnly;
                _performSearch(_searchController.text);
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _showHealthyOnly ? AppColors.accentGreen.withOpacity(0.2) : AppColors.darkCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _showHealthyOnly ? AppColors.accentGreen : Colors.transparent,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _showHealthyOnly ? Iconsax.tick_circle5 : Iconsax.tick_circle,
                    size: 16,
                    color: _showHealthyOnly ? AppColors.accentGreen : AppColors.textGrey,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Healthy Only',
                    style: TextStyle(
                      color: _showHealthyOnly ? AppColors.accentGreen : AppColors.textGrey,
                      fontSize: 12,
                      fontWeight: _showHealthyOnly ? FontWeight.w600 : FontWeight.normal,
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

  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Iconsax.search_status, size: 64, color: AppColors.textGrey.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text('No foods found', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Try a different search term', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final food = _searchResults[index];
        return _buildFoodCard(food, index)
            .animate()
            .fadeIn(delay: Duration(milliseconds: 50 * index.clamp(0, 10)), duration: 300.ms)
            .slideX(begin: 0.1);
      },
    );
  }

  Widget _buildFoodCard(FoodItem food, int index) {
    final healthColor = food.isHealthy ? AppColors.accentGreen : AppColors.accentOrange;
    
    return GestureDetector(
      onTap: () => _showFoodDetail(food),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            // Health indicator
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: healthColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${food.healthRating}',
                    style: TextStyle(
                      color: healthColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    '/10',
                    style: TextStyle(color: healthColor.withOpacity(0.7), fontSize: 10),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            
            // Food info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          food.name,
                          style: const TextStyle(
                            color: AppColors.textLight,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: healthColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          food.isHealthy ? 'Healthy' : 'Limit',
                          style: TextStyle(color: healthColor, fontSize: 10, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    food.category,
                    style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildNutrientChip('${food.calories}', 'kcal', AppColors.accentOrange),
                      const SizedBox(width: 8),
                      _buildNutrientChip('${food.protein}g', 'P', AppColors.accentPink),
                      const SizedBox(width: 8),
                      _buildNutrientChip('${food.carbs}g', 'C', AppColors.accent),
                      const SizedBox(width: 8),
                      _buildNutrientChip('${food.fats}g', 'F', AppColors.accentGreen),
                    ],
                  ),
                ],
              ),
            ),
            
            const Icon(Iconsax.arrow_right_3, color: AppColors.textGrey, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildNutrientChip(String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(width: 2),
          Text(label, style: TextStyle(color: color.withOpacity(0.7), fontSize: 9)),
        ],
      ),
    );
  }


  void _showFoodDetail(FoodItem food) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _FoodDetailSheet(food: food),
    );
  }
}

class _FoodDetailSheet extends StatelessWidget {
  final FoodItem food;

  const _FoodDetailSheet({required this.food});

  @override
  Widget build(BuildContext context) {
    final healthColor = food.isHealthy ? AppColors.accentGreen : AppColors.accentOrange;
    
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
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with health rating
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(food.name, style: Theme.of(context).textTheme.headlineSmall),
                            const SizedBox(height: 4),
                            Text(food.category, style: const TextStyle(color: AppColors.textGrey)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: healthColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${food.healthRating}',
                              style: TextStyle(color: healthColor, fontWeight: FontWeight.bold, fontSize: 28),
                            ),
                            Text('/10', style: TextStyle(color: healthColor.withOpacity(0.7), fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Health status banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: healthColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: healthColor.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          food.isHealthy ? Iconsax.tick_circle : Iconsax.warning_2,
                          color: healthColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            food.healthNote,
                            style: TextStyle(color: healthColor, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Nutrition facts
                  Text('Nutrition Facts', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  _buildNutritionGrid(),
                  const SizedBox(height: 24),
                  
                  // Ingredients
                  Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: food.ingredients.map((ing) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.darkCardLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(ing, style: const TextStyle(color: AppColors.textLight, fontSize: 13)),
                    )).toList(),
                  ),
                  const SizedBox(height: 24),
                  
                  // How to make
                  Text('How to Make', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      food.howToMake,
                      style: const TextStyle(color: AppColors.textLight, height: 1.6),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildNutritionGrid() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkCardLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildNutrientTile('Calories', '${food.calories}', 'kcal', AppColors.accentOrange)),
              const SizedBox(width: 12),
              Expanded(child: _buildNutrientTile('Protein', '${food.protein}', 'g', AppColors.accentPink)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildNutrientTile('Carbs', '${food.carbs}', 'g', AppColors.accent)),
              const SizedBox(width: 12),
              Expanded(child: _buildNutrientTile('Fats', '${food.fats}', 'g', AppColors.accentGreen)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildNutrientTile('Fiber', '${food.fiber}', 'g', AppColors.primaryStart)),
              const SizedBox(width: 12),
              Expanded(child: _buildNutrientTile('Sugar', '${food.sugar}', 'g', AppColors.accentPink)),
            ],
          ),
          const SizedBox(height: 12),
          _buildNutrientTile('Sodium', '${food.sodium}', 'mg', AppColors.textGrey),
        ],
      ),
    );
  }

  Widget _buildNutrientTile(String label, String value, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
          Row(
            children: [
              Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(width: 2),
              Text(unit, style: TextStyle(color: color.withOpacity(0.7), fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}
