import 'package:equatable/equatable.dart';

/// A single progress record entry
class ProgressRecord extends Equatable {
  final String id;
  final String userId;
  final DateTime timestamp;
  final double? weightKg;
  final String? completedWorkoutId;
  final Map<String, dynamic>? additionalData;
  
  const ProgressRecord({
    required this.id,
    required this.userId,
    required this.timestamp,
    this.weightKg,
    this.completedWorkoutId,
    this.additionalData,
  });
  
  /// Check if this is a weight log entry
  bool get isWeightLog => weightKg != null;
  
  /// Check if this is a workout completion entry
  bool get isWorkoutCompletion => completedWorkoutId != null;
  
  ProgressRecord copyWith({
    String? id,
    String? userId,
    DateTime? timestamp,
    double? weightKg,
    String? completedWorkoutId,
    Map<String, dynamic>? additionalData,
  }) {
    return ProgressRecord(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      timestamp: timestamp ?? this.timestamp,
      weightKg: weightKg ?? this.weightKg,
      completedWorkoutId: completedWorkoutId ?? this.completedWorkoutId,
      additionalData: additionalData ?? this.additionalData,
    );
  }
  
  @override
  List<Object?> get props => [
    id, 
    userId, 
    timestamp, 
    weightKg, 
    completedWorkoutId, 
    additionalData,
  ];
}
