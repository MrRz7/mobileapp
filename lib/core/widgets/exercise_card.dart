import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:iconsax/iconsax.dart';
import '../theme/app_theme.dart';
import '../data/exercise_database.dart';

class ExerciseCard extends StatelessWidget {
  final String name;
  final int sets;
  final int reps;
  final int? durationSeconds;
  final bool isCompleted;
  final VoidCallback? onTap;
  final VoidCallback? onComplete;

  const ExerciseCard({
    super.key,
    required this.name,
    required this.sets,
    required this.reps,
    this.durationSeconds,
    this.isCompleted = false,
    this.onTap,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final exerciseData = ExerciseDatabase.getExercise(name);
    final imageUrl = exerciseData?.gifUrl ?? ExerciseDatabase.getGifUrl(name);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCompleted
              ? AppColors.accentGreen.withOpacity(0.5)
              : Colors.white.withOpacity(0.1),
          width: isCompleted ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Exercise GIF/Image
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: AppColors.darkCardLight,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: AppColors.darkCardLight,
                        highlightColor: AppColors.darkCard,
                        child: Container(color: AppColors.darkCardLight),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: AppColors.darkCardLight,
                        child: const Icon(
                          Iconsax.activity,
                          color: AppColors.primaryStart,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Exercise Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (exerciseData != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          exerciseData.muscleGroups.join(' • '),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.accent,
                              ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildInfoChip(
                            context,
                            Iconsax.repeat,
                            '$sets sets',
                          ),
                          const SizedBox(width: 12),
                          if (durationSeconds != null)
                            _buildInfoChip(
                              context,
                              Iconsax.timer_1,
                              '${durationSeconds! ~/ 60}:${(durationSeconds! % 60).toString().padLeft(2, '0')}',
                            )
                          else
                            _buildInfoChip(
                              context,
                              Iconsax.flash_1,
                              '$reps reps',
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Complete button
                GestureDetector(
                  onTap: onComplete,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: isCompleted ? AppColors.successGradient : null,
                      color: isCompleted ? null : AppColors.darkCardLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      isCompleted ? Iconsax.tick_circle5 : Iconsax.tick_circle,
                      color: isCompleted ? Colors.white : AppColors.textGrey,
                      size: 24,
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

  Widget _buildInfoChip(BuildContext context, IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.darkCardLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.accent),
          const SizedBox(width: 6),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textLight,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
