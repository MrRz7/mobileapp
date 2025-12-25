import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/diet_plan.dart';
import '../models/diet_plan_dto.dart';

abstract class FirebaseDietPlanDataSource {
  Future<DietPlan> savePlan(DietPlan plan);
  Future<DietPlan?> getCurrentPlan(String userId);
  Future<void> deletePlan(String planId);
}

class FirebaseDietPlanDataSourceImpl implements FirebaseDietPlanDataSource {
  final FirebaseFirestore _firestore;
  
  FirebaseDietPlanDataSourceImpl(this._firestore);
  
  CollectionReference<Map<String, dynamic>> get _plansCollection =>
      _firestore.collection('dietPlans');
  
  @override
  Future<DietPlan> savePlan(DietPlan plan) async {
    try {
      final dto = DietPlanDto.fromEntity(plan);
      await _plansCollection.doc(plan.id).set(dto.toJson());
      return plan;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<DietPlan?> getCurrentPlan(String userId) async {
    try {
      final query = await _plansCollection
          .where('userId', isEqualTo: userId)
          .orderBy('generatedAt', descending: true)
          .limit(1)
          .get();
      
      if (query.docs.isEmpty) return null;
      
      final data = query.docs.first.data();
      data['id'] = query.docs.first.id;
      return DietPlanDto.fromJson(data).toEntity();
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
