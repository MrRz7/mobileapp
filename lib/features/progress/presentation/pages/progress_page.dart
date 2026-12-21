import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/data/user_data_store.dart';
import '../../domain/progress_analytics.dart';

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
    final analytics = ProgressAnalytics.fromEntries(
      entries: UserDataStore.getCurrentUserWorkoutHistory(),
      period: ProgressPeriod.values[_selectedPeriod],
      now: DateTime.now(),
    );
    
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
                _buildActivityChart(analytics)
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms)
                    .slideY(begin: 0.2),
                const SizedBox(height: 24),
                _buildStatsGrid(analytics)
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

  Widget _buildActivityChart(ProgressAnalytics analytics) {
    final spots = <FlSpot>[
      for (var i = 0; i < analytics.workoutsPerBucket.length; i++)
        FlSpot(i.toDouble(), analytics.workoutsPerBucket[i].toDouble()),
    ];
    final maxWorkouts = analytics.workoutsPerBucket.fold<int>(
      0,
      (maximum, value) => value > maximum ? value : maximum,
    );

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Workout Activity', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Workouts completed this ${analytics.period.name}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          if (analytics.workouts == 0)
            const SizedBox(
              height: 200,
              child: Center(child: Text('No workouts recorded for this period yet.')),
            )
          else
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: (spots.length - 1).toDouble(),
                  minY: 0,
                  maxY: (maxWorkouts + 1).toDouble(),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: AppColors.darkCardLight,
                      strokeWidth: 1,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= analytics.bucketLabels.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              analytics.bucketLabels[index],
                              style: const TextStyle(color: AppColors.textGrey, fontSize: 11),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        interval: 1,
                        getTitlesWidget: (value, meta) => Text(
                          value.toInt().toString(),
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 11),
                        ),
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      gradient: AppColors.primaryGradient,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(show: true),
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
            ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(ProgressAnalytics analytics) {
    String formatCalories(int calories) {
      if (calories >= 1000) return '${(calories / 1000).toStringAsFixed(1)}k';
      return calories.toString();
    }

    final periodLabel = switch (analytics.period) {
      ProgressPeriod.week => 'This week',
      ProgressPeriod.month => 'This month',
      ProgressPeriod.year => 'This year',
    };

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Workouts',
            analytics.workouts.toString(),
            periodLabel,
            Iconsax.activity,
            AppColors.accentGradient,
            analytics.workouts > 0 ? '${analytics.workouts} completed' : 'No workouts yet',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Calories',
            formatCalories(analytics.caloriesBurned),
            'Burned',
            Iconsax.flash_1,
            AppColors.warmGradient,
            analytics.caloriesBurned > 0 ? 'Keep burning!' : 'Get moving!',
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
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textGrey,
            ),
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
