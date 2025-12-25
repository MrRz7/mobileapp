import 'package:equatable/equatable.dart';
import '../../../../core/entities/date_range.dart';

/// Summary of progress over a period
class ProgressSummary extends Equatable {
  final double weightChange;
  final int completedWorkouts;
  final int scheduledWorkouts;
  final double consistencyScore;
  final DateRange period;
  
  const ProgressSummary({
    required this.weightChange,
    required this.completedWorkouts,
    required this.scheduledWorkouts,
    required this.consistencyScore,
    required this.period,
  });
  
  /// Check if user has perfect consistency (100%)
  bool get hasPerfectConsistency => consistencyScore >= 100.0;
  
  /// Check if user gained weight
  bool get gainedWeight => weightChange > 0;
  
  /// Check if user lost weight
  bool get lostWeight => weightChange < 0;
  
  @override
  List<Object?> get props => [
    weightChange, 
    completedWorkouts, 
    scheduledWorkouts, 
    consistencyScore, 
    period,
  ];
}
