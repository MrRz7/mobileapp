import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/core/entities/enums.dart';
import 'package:adaptive_fitness_coach/core/constants/app_constants.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/entities/user_profile.dart';
import 'package:adaptive_fitness_coach/features/training/domain/usecases/generate_training_plan_usecase.dart';
import 'package:adaptive_fitness_coach/features/training/domain/usecases/plan_adaptation_usecase.dart';

void main() {
  group('Training Plan Generation', () {
    /// **Feature: adaptive-fitness-coach, Property 7: Training Plan Workout Day Count**
    /// **Validates: Requirements 5.1**
    test('should generate plan with 3-5 workout days for any profile', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final profile = _generateRandomProfile(random);
        
        final plan = GenerateTrainingPlanUseCase.generatePlan('user-$i', profile);
        
        expect(plan.workoutDayCount, 
          inInclusiveRange(
            AppConstants.minWorkoutDaysPerWeek, 
            AppConstants.maxWorkoutDaysPerWeek,
          ),
          reason: 'Workout days should be between 3 and 5');
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 8: Training Plan Rest Day Spacing**
    /// **Validates: Requirements 5.2**
    test('should not have more than 3 consecutive workout days', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final profile = _generateRandomProfile(random);
        
        final plan = GenerateTrainingPlanUseCase.generatePlan('user-$i', profile);
        
        int consecutiveWorkouts = 0;
        int maxConsecutive = 0;
        
        for (final day in plan.weeklySchedule) {
          if (!day.isRestDay) {
            consecutiveWorkouts++;
            if (consecutiveWorkouts > maxConsecutive) {
              maxConsecutive = consecutiveWorkouts;
            }
          } else {
            consecutiveWorkouts = 0;
          }
        }
        
        expect(maxConsecutive, 
          lessThanOrEqualTo(AppConstants.maxConsecutiveWorkoutDays),
          reason: 'Should not have more than 3 consecutive workout days');
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 9: Training Plan Workout Type by Goal**
    /// **Validates: Requirements 5.3, 5.4, 5.5**
    test('should prioritize workout types based on fitness goal', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final profile = _generateRandomProfile(random);
        
        final plan = GenerateTrainingPlanUseCase.generatePlan('user-$i', profile);
        
        int cardioCount = 0;
        int strengthCount = 0;
        
        for (final day in plan.weeklySchedule) {
          if (!day.isRestDay && day.session != null) {
            if (day.session!.type == WorkoutType.cardio) {
              cardioCount++;
            } else if (day.session!.type == WorkoutType.strength) {
              strengthCount++;
            }
          }
        }
        
        switch (profile.fitnessGoal) {
          case FitnessGoal.loseWeight:
            expect(cardioCount, greaterThan(strengthCount),
              reason: 'Lose weight should have more cardio than strength');
            break;
          case FitnessGoal.gainMuscle:
            expect(strengthCount, greaterThan(cardioCount),
              reason: 'Gain muscle should have more strength than cardio');
            break;
          case FitnessGoal.maintain:
            expect((cardioCount - strengthCount).abs(), lessThanOrEqualTo(1),
              reason: 'Maintain should have balanced cardio and strength');
            break;
        }
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 10: Workout Duration Range**
    /// **Validates: Requirements 5.6**
    test('should have workout duration between 30-60 minutes', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final profile = _generateRandomProfile(random);
        
        final plan = GenerateTrainingPlanUseCase.generatePlan('user-$i', profile);
        
        for (final day in plan.weeklySchedule) {
          if (!day.isRestDay && day.session != null) {
            expect(day.session!.durationMinutes,
              inInclusiveRange(
                AppConstants.minWorkoutDurationMinutes,
                AppConstants.maxWorkoutDurationMinutes,
              ),
              reason: 'Workout duration should be between 30 and 60 minutes');
          }
        }
      }
    });
  });

  group('Plan Adaptation Triggers', () {
    /// **Feature: adaptive-fitness-coach, Property 11: Weight Change Triggers Plan Regeneration**
    /// **Validates: Requirements 6.1**
    test('should trigger regeneration for weight change > 2kg', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final previousWeight = 50.0 + random.nextDouble() * 100;
        final weightChange = random.nextDouble() * 10 - 5; // -5 to +5 kg
        final currentWeight = previousWeight + weightChange;
        
        final shouldRegenerate = PlanAdaptationUseCase.shouldRegenerateForWeightChange(
          previousWeight,
          currentWeight,
        );
        
        final expectedRegenerate = weightChange.abs() > AppConstants.weightChangeTriggerKg;
        
        expect(shouldRegenerate, equals(expectedRegenerate),
          reason: 'Weight change of $weightChange kg');
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 12: Missed Workouts Trigger Intensity Reduction**
    /// **Validates: Requirements 6.2**
    test('should trigger intensity reduction for 3+ consecutive missed workouts', () {
      for (int missed = 0; missed <= 10; missed++) {
        final shouldReduce = PlanAdaptationUseCase.shouldReduceIntensity(missed);
        
        final expectedReduce = missed >= AppConstants.missedWorkoutsTrigger;
        
        expect(shouldReduce, equals(expectedReduce),
          reason: '$missed consecutive missed workouts');
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 13: Goal Change Triggers Plan Regeneration**
    /// **Validates: Requirements 6.3**
    test('should trigger regeneration for any goal change', () {
      for (final previousGoal in FitnessGoal.values) {
        for (final currentGoal in FitnessGoal.values) {
          final shouldRegenerate = PlanAdaptationUseCase.shouldRegenerateForGoalChange(
            previousGoal.name,
            currentGoal.name,
          );
          
          final expectedRegenerate = previousGoal != currentGoal;
          
          expect(shouldRegenerate, equals(expectedRegenerate),
            reason: 'Goal change from $previousGoal to $currentGoal');
        }
      }
    });

    /// **Feature: adaptive-fitness-coach, Property 14: Perfect Completion Triggers Intensity Increase Offer**
    /// **Validates: Requirements 6.5**
    test('should offer intensity increase for 2 weeks of perfect completion', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final scheduledWeek1 = 3 + random.nextInt(3); // 3-5
        final scheduledWeek2 = 3 + random.nextInt(3); // 3-5
        final completedWeek1 = random.nextInt(scheduledWeek1 + 2); // 0 to scheduled+1
        final completedWeek2 = random.nextInt(scheduledWeek2 + 2); // 0 to scheduled+1
        
        final shouldOffer = PlanAdaptationUseCase.shouldOfferIntensityIncrease(
          completedWorkoutsWeek1: completedWeek1,
          scheduledWorkoutsWeek1: scheduledWeek1,
          completedWorkoutsWeek2: completedWeek2,
          scheduledWorkoutsWeek2: scheduledWeek2,
        );
        
        final week1Perfect = completedWeek1 >= scheduledWeek1;
        final week2Perfect = completedWeek2 >= scheduledWeek2;
        final expectedOffer = week1Perfect && week2Perfect;
        
        expect(shouldOffer, equals(expectedOffer),
          reason: 'Week1: $completedWeek1/$scheduledWeek1, Week2: $completedWeek2/$scheduledWeek2');
      }
    });
  });
}

UserProfile _generateRandomProfile(Random random) {
  return UserProfile(
    weightKg: 50.0 + random.nextDouble() * 100,
    heightCm: 150.0 + random.nextDouble() * 50,
    age: 18 + random.nextInt(60),
    gender: Gender.values[random.nextInt(Gender.values.length)],
    fitnessGoal: FitnessGoal.values[random.nextInt(FitnessGoal.values.length)],
    activityLevel: ActivityLevel.values[random.nextInt(ActivityLevel.values.length)],
  );
}
