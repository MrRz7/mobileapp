import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:adaptive_fitness_coach/features/progress/domain/usecases/log_workout_completion_usecase.dart';
import 'package:adaptive_fitness_coach/features/progress/domain/usecases/log_weight_usecase.dart';
import 'package:adaptive_fitness_coach/features/progress/domain/usecases/calculate_consistency_score_usecase.dart';

void main() {
  group('Workout Completion Logging', () {
    /// **Feature: adaptive-fitness-coach, Property 18: Workout Completion Record Integrity**
    /// **Validates: Requirements 8.1**
    test('should create record with non-null timestamp and workout ID', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final userId = 'user-${random.nextInt(1000)}';
        final workoutId = 'workout-${random.nextInt(1000)}';
        
        final record = LogWorkoutCompletionUseCase.createRecord(userId, workoutId);
        
        // Verify timestamp is not null (it's a DateTime, so always non-null)
        expect(record.timestamp, isNotNull,
          reason: 'Timestamp should not be null');
        
        // Verify workout ID is present
        expect(record.completedWorkoutId, equals(workoutId),
          reason: 'Workout ID should match');
        expect(record.completedWorkoutId, isNotNull,
          reason: 'Workout ID should not be null');
        
        // Verify user ID is correct
        expect(record.userId, equals(userId),
          reason: 'User ID should match');
        
        // Verify record passes validation
        expect(LogWorkoutCompletionUseCase.validateRecord(record), isTrue,
          reason: 'Record should pass validation');
      }
    });
  });

  group('Weight Logging', () {
    /// **Feature: adaptive-fitness-coach, Property 19: Weight Log Record Integrity**
    /// **Validates: Requirements 8.2**
    test('should create record with non-null timestamp and weight value', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final userId = 'user-${random.nextInt(1000)}';
        final weight = 40.0 + random.nextDouble() * 160; // 40-200 kg
        
        final record = LogWeightUseCase.createRecord(userId, weight);
        
        // Verify timestamp is not null
        expect(record.timestamp, isNotNull,
          reason: 'Timestamp should not be null');
        
        // Verify weight is present and correct
        expect(record.weightKg, equals(weight),
          reason: 'Weight should match');
        expect(record.weightKg, isNotNull,
          reason: 'Weight should not be null');
        
        // Verify user ID is correct
        expect(record.userId, equals(userId),
          reason: 'User ID should match');
        
        // Verify record passes validation
        expect(LogWeightUseCase.validateRecord(record), isTrue,
          reason: 'Record should pass validation');
      }
    });
  });

  group('Consistency Score Calculation', () {
    /// **Feature: adaptive-fitness-coach, Property 20: Consistency Score Calculation**
    /// **Validates: Requirements 8.3**
    test('should calculate score correctly and bound between 0-100', () {
      final random = Random(42);
      
      for (int i = 0; i < 100; i++) {
        final scheduled = random.nextInt(10); // 0-9 scheduled
        final completed = random.nextInt(15); // 0-14 completed (can exceed scheduled)
        
        final score = CalculateConsistencyScoreUseCase.calculate(
          completed,
          scheduled,
        );
        
        // Verify score is bounded
        expect(score, greaterThanOrEqualTo(0.0),
          reason: 'Score should be >= 0');
        expect(score, lessThanOrEqualTo(100.0),
          reason: 'Score should be <= 100');
        
        // Verify calculation is correct
        if (scheduled <= 0) {
          expect(score, equals(0.0),
            reason: 'Score should be 0 when no workouts scheduled');
        } else {
          final expectedScore = (completed / scheduled) * 100;
          final boundedExpected = expectedScore.clamp(0.0, 100.0);
          expect(score, equals(boundedExpected),
            reason: 'Score for $completed/$scheduled');
        }
      }
    });

    test('should handle edge cases correctly', () {
      // Zero scheduled
      expect(CalculateConsistencyScoreUseCase.calculate(5, 0), equals(0.0));
      
      // Zero completed
      expect(CalculateConsistencyScoreUseCase.calculate(0, 5), equals(0.0));
      
      // Perfect completion
      expect(CalculateConsistencyScoreUseCase.calculate(5, 5), equals(100.0));
      
      // Over completion (capped at 100)
      expect(CalculateConsistencyScoreUseCase.calculate(10, 5), equals(100.0));
      
      // Partial completion
      expect(CalculateConsistencyScoreUseCase.calculate(3, 5), equals(60.0));
    });
  });
}
