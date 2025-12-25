import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/core/entities/enums.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/entities/user.dart';
import 'package:adaptive_fitness_coach/features/profile/domain/entities/user_profile.dart';
import 'package:adaptive_fitness_coach/features/profile/data/models/user_dto.dart';
import 'package:adaptive_fitness_coach/features/training/domain/entities/workout_plan.dart';
import 'package:adaptive_fitness_coach/features/training/domain/entities/workout_day.dart';
import 'package:adaptive_fitness_coach/features/training/domain/entities/workout_session.dart';
import 'package:adaptive_fitness_coach/features/training/domain/entities/exercise.dart';
import 'package:adaptive_fitness_coach/features/training/data/models/workout_plan_dto.dart';
import 'package:adaptive_fitness_coach/features/diet/domain/entities/diet_plan.dart';
import 'package:adaptive_fitness_coach/features/diet/domain/entities/macronutrients.dart';
import 'package:adaptive_fitness_coach/features/diet/domain/entities/meal_suggestion.dart';
import 'package:adaptive_fitness_coach/features/diet/data/models/diet_plan_dto.dart';
import 'package:adaptive_fitness_coach/features/progress/domain/entities/progress_record.dart';
import 'package:adaptive_fitness_coach/features/progress/data/models/progress_record_dto.dart';

void main() {
  group('Entity Serialization Round-Trip', () {
    /// **Feature: adaptive-fitness-coach, Property 22: Entity Serialization Round-Trip**
    /// **Validates: Requirements 12.1, 12.2, 12.3, 12.4, 12.5**
    
    test('User entity should survive JSON round-trip', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final user = _generateRandomUser(random, i);
        
        // Serialize to DTO then to JSON
        final dto = UserDto.fromEntity(user);
        final json = dto.toJson();
        
        // Deserialize back
        final restoredDto = UserDto.fromJson(json);
        final restoredUser = restoredDto.toEntity();
        
        // Verify equality
        expect(restoredUser.id, equals(user.id));
        expect(restoredUser.email, equals(user.email));
        
        if (user.profile != null) {
          expect(restoredUser.profile, isNotNull);
          expect(restoredUser.profile!.weightKg, equals(user.profile!.weightKg));
          expect(restoredUser.profile!.heightCm, equals(user.profile!.heightCm));
          expect(restoredUser.profile!.age, equals(user.profile!.age));
          expect(restoredUser.profile!.fitnessGoal, equals(user.profile!.fitnessGoal));
          expect(restoredUser.profile!.activityLevel, equals(user.profile!.activityLevel));
        }
      }
    });

    test('WorkoutPlan entity should survive JSON round-trip', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final plan = _generateRandomWorkoutPlan(random, i);
        
        // Serialize to DTO then to JSON
        final dto = WorkoutPlanDto.fromEntity(plan);
        final json = dto.toJson();
        
        // Deserialize back
        final restoredDto = WorkoutPlanDto.fromJson(json);
        final restoredPlan = restoredDto.toEntity();
        
        // Verify equality
        expect(restoredPlan.id, equals(plan.id));
        expect(restoredPlan.userId, equals(plan.userId));
        expect(restoredPlan.weeklySchedule.length, equals(plan.weeklySchedule.length));
        
        for (int j = 0; j < plan.weeklySchedule.length; j++) {
          final original = plan.weeklySchedule[j];
          final restored = restoredPlan.weeklySchedule[j];
          
          expect(restored.day, equals(original.day));
          expect(restored.isRestDay, equals(original.isRestDay));
          
          if (!original.isRestDay && original.session != null) {
            expect(restored.session, isNotNull);
            expect(restored.session!.type, equals(original.session!.type));
            expect(restored.session!.durationMinutes, equals(original.session!.durationMinutes));
          }
        }
      }
    });

    test('DietPlan entity should survive JSON round-trip', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final plan = _generateRandomDietPlan(random, i);
        
        // Serialize to DTO then to JSON
        final dto = DietPlanDto.fromEntity(plan);
        final json = dto.toJson();
        
        // Deserialize back
        final restoredDto = DietPlanDto.fromJson(json);
        final restoredPlan = restoredDto.toEntity();
        
        // Verify equality
        expect(restoredPlan.id, equals(plan.id));
        expect(restoredPlan.userId, equals(plan.userId));
        expect(restoredPlan.dailyCalories, equals(plan.dailyCalories));
        expect(restoredPlan.macros.proteinGrams, equals(plan.macros.proteinGrams));
        expect(restoredPlan.macros.carbsGrams, equals(plan.macros.carbsGrams));
        expect(restoredPlan.macros.fatsGrams, equals(plan.macros.fatsGrams));
        expect(restoredPlan.mealSuggestions.length, equals(plan.mealSuggestions.length));
        
        for (int j = 0; j < plan.mealSuggestions.length; j++) {
          final original = plan.mealSuggestions[j];
          final restored = restoredPlan.mealSuggestions[j];
          
          expect(restored.id, equals(original.id));
          expect(restored.name, equals(original.name));
          expect(restored.calories, equals(original.calories));
          expect(restored.mealType, equals(original.mealType));
        }
      }
    });

    test('ProgressRecord entity should survive JSON round-trip', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final record = _generateRandomProgressRecord(random, i);
        
        // Serialize to DTO then to JSON
        final dto = ProgressRecordDto.fromEntity(record);
        final json = dto.toJson();
        
        // Deserialize back
        final restoredDto = ProgressRecordDto.fromJson(json);
        final restoredRecord = restoredDto.toEntity();
        
        // Verify equality
        expect(restoredRecord.id, equals(record.id));
        expect(restoredRecord.userId, equals(record.userId));
        expect(restoredRecord.weightKg, equals(record.weightKg));
        expect(restoredRecord.completedWorkoutId, equals(record.completedWorkoutId));
      }
    });
  });
}

User _generateRandomUser(Random random, int index) {
  final hasProfile = random.nextBool();
  
  return User(
    id: 'user-$index',
    email: 'user$index@example.com',
    profile: hasProfile ? UserProfile(
      weightKg: 50.0 + random.nextDouble() * 100,
      heightCm: 150.0 + random.nextDouble() * 50,
      age: 18 + random.nextInt(60),
      gender: Gender.values[random.nextInt(Gender.values.length)],
      fitnessGoal: FitnessGoal.values[random.nextInt(FitnessGoal.values.length)],
      activityLevel: ActivityLevel.values[random.nextInt(ActivityLevel.values.length)],
    ) : null,
    createdAt: DateTime.now().subtract(Duration(days: random.nextInt(365))),
    updatedAt: DateTime.now(),
  );
}

WorkoutPlan _generateRandomWorkoutPlan(Random random, int index) {
  final schedule = <WorkoutDay>[];
  
  for (final day in DayOfWeek.values) {
    final isRestDay = random.nextBool();
    
    if (isRestDay) {
      schedule.add(WorkoutDay.restDay(day));
    } else {
      schedule.add(WorkoutDay.workoutDay(
        day,
        WorkoutSession(
          type: WorkoutType.values[random.nextInt(WorkoutType.values.length)],
          durationMinutes: 30 + random.nextInt(31),
          exercises: [
            Exercise(
              name: 'Exercise ${random.nextInt(100)}',
              sets: 3 + random.nextInt(3),
              reps: 8 + random.nextInt(8),
            ),
          ],
        ),
      ));
    }
  }
  
  return WorkoutPlan(
    id: 'plan-$index',
    userId: 'user-$index',
    weeklySchedule: schedule,
    generatedAt: DateTime.now(),
    expiresAt: DateTime.now().add(const Duration(days: 7)),
  );
}

DietPlan _generateRandomDietPlan(Random random, int index) {
  final dailyCalories = 1500 + random.nextInt(1000);
  
  return DietPlan(
    id: 'diet-$index',
    userId: 'user-$index',
    dailyCalories: dailyCalories,
    macros: Macronutrients(
      proteinGrams: 100 + random.nextInt(100),
      carbsGrams: 150 + random.nextInt(150),
      fatsGrams: 50 + random.nextInt(50),
    ),
    mealSuggestions: MealType.values.map((type) => MealSuggestion(
      id: 'meal-$index-${type.name}',
      mealType: type,
      name: '${type.displayName} Meal',
      calories: dailyCalories ~/ 4,
      macros: Macronutrients(
        proteinGrams: 25 + random.nextInt(25),
        carbsGrams: 40 + random.nextInt(40),
        fatsGrams: 10 + random.nextInt(15),
      ),
    )).toList(),
    generatedAt: DateTime.now(),
  );
}

ProgressRecord _generateRandomProgressRecord(Random random, int index) {
  final hasWeight = random.nextBool();
  final hasWorkout = random.nextBool();
  
  return ProgressRecord(
    id: 'record-$index',
    userId: 'user-$index',
    timestamp: DateTime.now().subtract(Duration(days: random.nextInt(30))),
    weightKg: hasWeight ? 50.0 + random.nextDouble() * 100 : null,
    completedWorkoutId: hasWorkout ? 'workout-${random.nextInt(100)}' : null,
  );
}
