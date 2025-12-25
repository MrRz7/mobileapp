import 'package:equatable/equatable.dart';
import '../../../../core/entities/enums.dart';
import 'workout_session.dart';

/// A single day in the weekly workout plan
class WorkoutDay extends Equatable {
  final DayOfWeek day;
  final bool isRestDay;
  final WorkoutSession? session;
  
  const WorkoutDay({
    required this.day,
    required this.isRestDay,
    this.session,
  });
  
  /// Factory for creating a rest day
  factory WorkoutDay.restDay(DayOfWeek day) {
    return WorkoutDay(day: day, isRestDay: true, session: null);
  }
  
  /// Factory for creating a workout day
  factory WorkoutDay.workoutDay(DayOfWeek day, WorkoutSession session) {
    return WorkoutDay(day: day, isRestDay: false, session: session);
  }
  
  WorkoutDay copyWith({
    DayOfWeek? day,
    bool? isRestDay,
    WorkoutSession? session,
  }) {
    return WorkoutDay(
      day: day ?? this.day,
      isRestDay: isRestDay ?? this.isRestDay,
      session: session ?? this.session,
    );
  }
  
  @override
  List<Object?> get props => [day, isRestDay, session];
}
