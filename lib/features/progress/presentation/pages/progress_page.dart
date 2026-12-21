import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/data/user_data_store.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  int _selectedPeriod = 1; // 0: Week, 1: Month, 2: Year

  @override
  void initState() {
    super.initState();
    // Listen for data changes
    UserDataStore.addListener(_onDataChanged);
  }
  
  @override
  void dispose() {
    UserDataStore.removeListener(_onDataChanged);
    super.dispose();
  }
  
  void _onDataChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = UserDataStore.getCurrentUserProfile();
    final progress = UserDataStore.getCurrentUserProgress();
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader().animate().fadeIn(duration: 500.ms),
                const SizedBox(height: 24),
                _buildPeriodSelector()
                    .animate()
                    .fadeIn(delay: 100.ms, duration: 500.ms),
                const SizedBox(height: 24),
                _buildWeightChart(profile, progress)
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms)
                    .slideY(begin: 0.2),
                const SizedBox(height: 24),
                _buildStatsGrid(progress)
                    .animate()
                    .fadeIn(delay: 300.ms, duration: 500.ms),
                const SizedBox(height: 24),
                _buildConsistencyCard(profile, progress)
                    .animate()
                    .fadeIn(delay: 400.ms, duration: 500.ms),
                const SizedBox(height: 24),
                _buildAchievements(profile)
                    .animate()
                    .fadeIn(delay: 500.ms, duration: 500.ms),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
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
              'Your Progress',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Track your fitness journey',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: AppColors.successGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Iconsax.chart_1, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildPeriodSelector() {
    final periods = ['Week', 'Month', 'Year'];
    
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: List.generate(3, (index) {
          final isSelected = _selectedPeriod == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedPeriod = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  periods[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textGrey,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildWeightChart(UserProfileData? profile, UserProgressData? progress) {
    final currentWeight = profile?.weight ?? 75.0;
    final weightChange = progress?.weightChange ?? 0.0;
    final weights = progress?.recentWeights ?? [currentWeight];
    final hasHistory = weights.isNotEmpty;
    
    // Generate chart data from weight history
    final spots = <FlSpot>[];
    for (var i = 0; i < weights.length && i < 5; i++) {
      spots.add(FlSpot(i.toDouble(), weights[i]));
    }
    if (spots.isEmpty) {
      spots.add(FlSpot(0, currentWeight));
    }
    
    // Use the plotted values so the chart bounds never reduce an empty list.
    final chartWeights = weights.isEmpty ? [currentWeight] : weights;
    final minWeight = chartWeights.reduce((a, b) => a < b ? a : b) - 2;
    final maxWeight = chartWeights.reduce((a, b) => a > b ? a : b) + 2;
    
    final isLosing = weightChange < 0;
    final changeColor = isLosing ? AppColors.accentGreen : (weightChange > 0 ? AppColors.accentOrange : AppColors.textGrey);
    final changeIcon = isLosing ? Iconsax.arrow_down_2 : (weightChange > 0 ? Iconsax.arrow_up_2 : Iconsax.minus);
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weight Progress',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '${currentWeight.toStringAsFixed(1)} kg',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: changeColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              changeIcon,
                              size: 14,
                              color: changeColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${weightChange >= 0 ? '+' : ''}${weightChange.toStringAsFixed(1)} kg',
                              style: TextStyle(
                                color: changeColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.darkCardLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Iconsax.weight,
                  color: AppColors.primaryStart,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          if (hasHistory)
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 1,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: AppColors.darkCardLight,
                        strokeWidth: 1,
                      );
                    },
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          final labels = ['W1', 'W2', 'W3', 'W4', 'W5'];
                          if (value.toInt() >= 0 && value.toInt() < labels.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                labels[value.toInt()],
                                style: const TextStyle(
                                  color: AppColors.textGrey,
                                  fontSize: 12,
                                ),
                              ),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${value.toInt()}',
                            style: const TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: (spots.length - 1).toDouble().clamp(1, 4),
                  minY: minWeight,
                  maxY: maxWeight,
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      gradient: AppColors.primaryGradient,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 5,
                            color: AppColors.primaryStart,
                            strokeWidth: 2,
                            strokeColor: Colors.white,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryStart.withOpacity(0.3),
                            AppColors.primaryStart.withOpacity(0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            _buildEmptyWeightChart(),
        ],
      ),
    );
  }

  Widget _buildEmptyWeightChart() {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Iconsax.weight,
            size: 56,
            color: AppColors.textGrey.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No weight history yet',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Update your weight in Settings to see your progress over time.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(UserProgressData? progress) {
    final workoutsMonth = progress?.workoutsThisMonth ?? 0;
    final caloriesMonth = progress?.caloriesBurnedThisMonth ?? 0;
    
    String formatCalories(int cal) {
      if (cal >= 1000) {
        return '${(cal / 1000).toStringAsFixed(1)}k';
      }
      return cal.toString();
    }
    
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Workouts',
            workoutsMonth.toString(),
            'This month',
            Iconsax.activity,
            AppColors.accentGradient,
            workoutsMonth > 0 ? '+$workoutsMonth this month' : 'Start working out!',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Calories',
            formatCalories(caloriesMonth),
            'Burned',
            Iconsax.flash_1,
            AppColors.warmGradient,
            caloriesMonth > 0 ? 'Keep burning!' : 'Get moving!',
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    LinearGradient gradient,
    String comparison,
  ) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const Icon(
                Iconsax.arrow_up_1,
                color: AppColors.accentGreen,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            comparison,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.accentGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConsistencyCard(UserProfileData? profile, UserProgressData? progress) {
    final consistency = progress?.consistencyPercent ?? 0;
    final weeklyDays = progress?.weeklyWorkoutDays ?? [false, false, false, false, false, false, false];
    final streak = profile?.currentStreak ?? 0;
    
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Workout Consistency',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: consistency >= 70 ? AppColors.successGradient : AppColors.warmGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$consistency%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
              final completed = index < weeklyDays.length ? weeklyDays[index] : false;
              
              return Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: completed 
                          ? AppColors.successGradient 
                          : null,
                      color: completed ? null : AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      completed ? Iconsax.tick_circle5 : Iconsax.close_circle,
                      color: completed ? Colors.white : AppColors.textGrey,
                      size: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    days[index],
                    style: TextStyle(
                      color: completed 
                          ? AppColors.textLight 
                          : AppColors.textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.accentGreen.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(Iconsax.cup, color: AppColors.accentGreen),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        streak > 0 ? '$streak Day Streak! 🔥' : 'Start your streak!',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.accentGreen,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        streak > 0 ? 'Keep it up! You\'re doing amazing!' : 'Complete a workout to begin',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievements(UserProfileData? profile) {
    final workouts = profile?.workoutsCompleted ?? 0;
    final streak = profile?.currentStreak ?? 0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Achievements',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildAchievementCard(
              '🏆',
              'First Week',
              workouts >= 3 ? 'Completed' : 'In Progress',
              workouts >= 3,
            )),
            const SizedBox(width: 12),
            Expanded(child: _buildAchievementCard(
              '💪',
              '10 Workouts',
              workouts >= 10 ? 'Achieved' : '${workouts}/10',
              workouts >= 10,
            )),
            const SizedBox(width: 12),
            Expanded(child: _buildAchievementCard(
              '🔥',
              '7 Day Streak',
              streak >= 7 ? 'Unlocked' : '${streak}/7',
              streak >= 7,
            )),
          ],
        ),
      ],
    );
  }

  Widget _buildAchievementCard(
    String emoji,
    String title,
    String subtitle,
    bool unlocked,
  ) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
