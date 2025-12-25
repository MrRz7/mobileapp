import 'package:equatable/equatable.dart';
import 'workout_day.dart';

/// A weekly workout plan
class WorkoutPlan extends Equatable {
  final String id;
  final String userId;
  final List<WorkoutDay> weeklySchedule;
  final DateTime generatedAt;
  final DateTime? expiresAt;
  
  const WorkoutPlan({
    required this.id,
    required this.userId,
    required this.weeklySchedule,
    required this.generatedAt,
    this.expiresAt,
  });
  
  /// Get the number of workout days (non-rest days)
  int get workoutDayCount => 
    weeklySchedule.where((day) => !day.isRestDay).length;
  
  /// Get the number of rest days
  int get restDayCount => 
    weeklySchedule.where((day) => day.isRestDay).length;
  
  /// Check if the plan has expired
  bool get isExpired => 
    expiresAt != null && DateTime.now().isAfter(expiresAt!);
  
  WorkoutPlan copyWith({
    String? id,
    String? userId,
    List<WorkoutDay>? weeklySchedule,
    DateTime? generatedAt,
    DateTime? expiresAt,
  }) {
    return WorkoutPlan(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      weeklySchedule: weeklySchedule ?? this.weeklySchedule,
      generatedAt: generatedAt ?? this.generatedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
  
  @override
  List<Object?> get props => [id, userId, weeklySchedule, generatedAt, expiresAt];
}
