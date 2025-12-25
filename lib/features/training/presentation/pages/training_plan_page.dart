import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/exercise_card.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/data/exercise_database.dart';
import '../../../../core/data/user_data_store.dart';
import '../../../../core/entities/enums.dart';
import '../cubit/training_plan_cubit.dart';
import '../../domain/entities/workout_plan.dart';
import '../../domain/entities/workout_day.dart';

class TrainingPlanPage extends StatefulWidget {
  const TrainingPlanPage({super.key});

  @override
  State<TrainingPlanPage> createState() => _TrainingPlanPageState();
}

class _TrainingPlanPageState extends State<TrainingPlanPage> {
  int _selectedDayIndex = 0;
  final Set<String> _completedExercises = {};
  bool _workoutCompleted = false;

  @override
  void initState() {
    super.initState();
    _selectedDayIndex = DateTime.now().weekday - 1;
    context.read<TrainingPlanCubit>().loadCurrentPlan('demo_user');
  }

  void _finishWorkout(int totalExercises, int caloriesBurned) {
    if (_completedExercises.isEmpty) return;
    
    // Update user stats
    UserDataStore.completeWorkout(
      exercisesCompleted: _completedExercises.length,
      caloriesBurned: caloriesBurned,
    );
    
    setState(() {
      _workoutCompleted = true;
    });
    
    // Show completion dialog
    _showWorkoutCompletedDialog(caloriesBurned);
  }

  void _showWorkoutCompletedDialog(int caloriesBurned) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.successGradient,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Icon(Iconsax.cup, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 24),
              Text(
                'Workout Complete! 🎉',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Text(
                'Great job! You crushed it today!',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCompletionStat('Exercises', '${_completedExercises.length}', Iconsax.activity),
                  _buildCompletionStat('Calories', '$caloriesBurned', Iconsax.flash_1),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      _completedExercises.clear();
                      _workoutCompleted = false;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('Done', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletionStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.darkCardLight,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: AppColors.accentGreen, size: 24),
        ),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: context.backgroundGradient,
        ),
        child: SafeArea(
          child: BlocBuilder<TrainingPlanCubit, TrainingPlanState>(
            builder: (context, state) {
              if (state is TrainingPlanLoading) {
                return const Center(
                  child:
                      CircularProgressIndicator(color: AppColors.primaryStart),
                );
              }

              if (state is TrainingPlanLoaded) {
                return _buildContent(state.plan);
              }

              return _buildEmptyState();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(WorkoutPlan plan) {
    final selectedDay = plan.weeklySchedule[_selectedDayIndex];
    final completedCount = _completedExercises.length;
    final totalExercises = selectedDay.session?.exercises.length ?? 0;
    final progress =
        totalExercises > 0 ? completedCount / totalExercises : 0.0;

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
                _buildProgressCard(progress, completedCount, totalExercises)
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms)
                    .slideY(begin: 0.2),
                const SizedBox(height: 24),
                _buildDaySelector(plan.weeklySchedule)
                    .animate()
                    .fadeIn(delay: 300.ms, duration: 500.ms),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
        if (selectedDay.isRestDay)
          SliverToBoxAdapter(
            child: _buildRestDayCard()
                .animate()
                .fadeIn(delay: 400.ms, duration: 500.ms)
                .scale(begin: const Offset(0.95, 0.95)),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final exercise = selectedDay.session!.exercises[index];
                  final exerciseId = '${_selectedDayIndex}_$index';
                  return ExerciseCard(
                    name: exercise.name,
                    sets: exercise.sets,
                    reps: exercise.reps,
                    durationSeconds: exercise.durationSeconds,
                    isCompleted: _completedExercises.contains(exerciseId),
                    onComplete: () {
                      setState(() {
                        if (_completedExercises.contains(exerciseId)) {
                          _completedExercises.remove(exerciseId);
                        } else {
                          _completedExercises.add(exerciseId);
                        }
                      });
                    },
                    onTap: () => _showExerciseDetail(exercise.name),
                  ).animate().fadeIn(
                        delay: Duration(milliseconds: 400 + (index * 100)),
                        duration: 500.ms,
                      ).slideX(begin: 0.2);
                },
                childCount: selectedDay.session?.exercises.length ?? 0,
              ),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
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
              'Today\'s Workout',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              _getFormattedDate(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Iconsax.calendar, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildProgressCard(double progress, int completed, int total) {
    final estimatedCalories = completed * 15; // ~15 cal per exercise
    
    return GlassCard(
      child: Column(
        children: [
          Row(
            children: [
              CircularPercentIndicator(
                radius: 45,
                lineWidth: 8,
                percent: progress,
                center: Text(
                  '${(progress * 100).toInt()}%',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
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
                      'Workout Progress',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$completed of $total exercises completed',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildStatChip(Iconsax.flash_1, '$estimatedCalories cal'),
                        const SizedBox(width: 12),
                        _buildStatChip(Iconsax.timer_1, '${completed * 5} min'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (completed > 0 && !_workoutCompleted) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _finishWorkout(total, estimatedCalories),
                icon: const Icon(Iconsax.tick_circle),
                label: Text(completed == total ? 'Complete Workout! 🎉' : 'Finish Workout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: completed == total ? AppColors.accentGreen : AppColors.primaryStart,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.darkCardLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.accentOrange),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.textLight,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaySelector(List<WorkoutDay> schedule) {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) {
          final isSelected = index == _selectedDayIndex;
          final isToday = index == DateTime.now().weekday - 1;
          final isRestDay = schedule[index].isRestDay;

          return GestureDetector(
            onTap: () => setState(() => _selectedDayIndex = index),
            child: Container(
              width: 56,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected ? null : AppColors.darkCard,
                borderRadius: BorderRadius.circular(16),
                border: isToday && !isSelected
                    ? Border.all(color: AppColors.primaryStart, width: 2)
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    days[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withOpacity(0.2)
                          : AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isRestDay ? Iconsax.moon : Iconsax.activity,
                      size: 16,
                      color: isSelected
                          ? Colors.white
                          : (isRestDay
                              ? AppColors.textGrey
                              : AppColors.accentGreen),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRestDayCard() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: GlassCard(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
        ),
        child: Column(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.accent.withOpacity(0.2),
                    AppColors.primaryStart.withOpacity(0.2),
                  ],
                ),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(
                Iconsax.moon,
                size: 50,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Rest Day',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              'Take time to recover and recharge.\nYour muscles grow during rest!',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildRestTip(Iconsax.drop, 'Stay Hydrated'),
                const SizedBox(width: 16),
                _buildRestTip(Iconsax.moon, 'Sleep Well'),
                const SizedBox(width: 16),
                _buildRestTip(Iconsax.heart, 'Light Stretch'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestTip(IconData icon, String text) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.darkCardLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.accent, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Iconsax.activity,
            size: 80,
            color: AppColors.textGrey.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No workout plan yet',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Complete your profile to get a personalized plan',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  void _showExerciseDetail(String exerciseName) {
    final exerciseData = ExerciseDatabase.getExercise(exerciseName);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) =>
          _ExerciseDetailSheet(exerciseName: exerciseName, data: exerciseData),
    );
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    return '${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }
}

class _ExerciseDetailSheet extends StatelessWidget {
  final String exerciseName;
  final ExerciseData? data;

  const _ExerciseDetailSheet({required this.exerciseName, this.data});

  @override
  Widget build(BuildContext context) {
    final gifUrl = data?.gifUrl ?? ExerciseDatabase.getGifUrl(exerciseName);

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
                  // Exercise GIF
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: AspectRatio(
                      aspectRatio: 16 / 10,
                      child: CachedNetworkImage(
                        imageUrl: gifUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColors.darkCardLight,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryStart,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.darkCardLight,
                          child: const Icon(
                            Iconsax.activity,
                            size: 60,
                            color: AppColors.primaryStart,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Exercise Name
                  Text(
                    data?.name ?? exerciseName,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),

                  if (data != null) ...[
                    const SizedBox(height: 12),
                    // Muscle Groups
                    Wrap(
                      spacing: 8,
                      children: data!.muscleGroups
                          .map((muscle) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.accent.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  muscle,
                                  style: const TextStyle(
                                    color: AppColors.accent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 16),

                    // Stats Row
                    Row(
                      children: [
                        _buildStatBadge(
                            Iconsax.flash_1,
                            '${data!.caloriesPerMinute} cal/min',
                            AppColors.accentOrange),
                        const SizedBox(width: 12),
                        _buildStatBadge(
                            Iconsax.chart_2, data!.difficulty, AppColors.accent),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Instructions
                    Text(
                      'Instructions',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ...data!.instructions.asMap().entries.map((entry) {
                      final index = entry.key;
                      final instruction = entry.value;
                      return _buildInstruction(context, '${index + 1}', instruction);
                    }),
                    const SizedBox(height: 24),

                    // Pro Tip
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.accentGreen.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.accentGreen.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Iconsax.lamp_on,
                              color: AppColors.accentGreen),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Pro Tip',
                                  style: TextStyle(
                                    color: AppColors.accentGreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  data!.tips,
                                  style: TextStyle(
                                    color: AppColors.accentGreen.withOpacity(0.9),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Watch Video Button
                    if (data!.videoUrl.isNotEmpty)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final uri = Uri.parse(data!.videoUrl);
                            if (await canLaunchUrl(uri)) {
                              await launchUrl(uri);
                            }
                          },
                          icon: const Icon(Iconsax.video_play),
                          label: const Text('Watch Video Tutorial'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                  ] else ...[
                    const SizedBox(height: 16),
                    Text(
                      'Perform this exercise with proper form and controlled movements.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstruction(BuildContext context, String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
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
                number,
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
                text,
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
