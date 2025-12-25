import 'package:equatable/equatable.dart';
import '../../../../core/entities/enums.dart';
import 'exercise.dart';

/// A workout session containing exercises
class WorkoutSession extends Equatable {
  final WorkoutType type;
  final int durationMinutes;
  final List<Exercise> exercises;
  
  const WorkoutSession({
    required this.type,
    required this.durationMinutes,
    required this.exercises,
  });
  
  WorkoutSession copyWith({
    WorkoutType? type,
    int? durationMinutes,
    List<Exercise>? exercises,
  }) {
    return WorkoutSession(
      type: type ?? this.type,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      exercises: exercises ?? this.exercises,
    );
  }
  
  @override
  List<Object?> get props => [type, durationMinutes, exercises];
}
