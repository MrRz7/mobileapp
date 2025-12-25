import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/workout_plan.dart';
import '../models/workout_plan_dto.dart';

abstract class FirebaseWorkoutPlanDataSource {
  Future<WorkoutPlan> savePlan(WorkoutPlan plan);
  Future<WorkoutPlan?> getCurrentPlan(String userId);
  Future<List<WorkoutPlan>> getPlanHistory(String userId);
  Future<void> deletePlan(String planId);
}

class FirebaseWorkoutPlanDataSourceImpl implements FirebaseWorkoutPlanDataSource {
  final FirebaseFirestore _firestore;
  
  FirebaseWorkoutPlanDataSourceImpl(this._firestore);
  
  CollectionReference<Map<String, dynamic>> get _plansCollection =>
      _firestore.collection('workoutPlans');
  
  @override
  Future<WorkoutPlan> savePlan(WorkoutPlan plan) async {
    try {
      final dto = WorkoutPlanDto.fromEntity(plan);
      await _plansCollection.doc(plan.id).set(dto.toJson());
      return plan;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<WorkoutPlan?> getCurrentPlan(String userId) async {
    try {
      final query = await _plansCollection
          .where('userId', isEqualTo: userId)
          .orderBy('generatedAt', descending: true)
          .limit(1)
          .get();
      
      if (query.docs.isEmpty) return null;
      
      final data = query.docs.first.data();
      data['id'] = query.docs.first.id;
      return WorkoutPlanDto.fromJson(data).toEntity();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<List<WorkoutPlan>> getPlanHistory(String userId) async {
    try {
      final query = await _plansCollection
          .where('userId', isEqualTo: userId)
          .orderBy('generatedAt', descending: true)
          .get();
      
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return WorkoutPlanDto.fromJson(data).toEntity();
      }).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<void> deletePlan(String planId) async {
    try {
      await _plansCollection.doc(planId).delete();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
