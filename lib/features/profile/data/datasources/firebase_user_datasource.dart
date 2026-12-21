import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/user_profile.dart';
import '../models/user_dto.dart';

abstract class FirebaseUserDataSource {
  Future<User> getUser(String userId);
  Future<User> saveProfile(String userId, UserProfile profile);
  Future<void> deleteUser(String userId);
  Future<double?> getPreviousWeight(String userId);
}

class FirebaseUserDataSourceImpl implements FirebaseUserDataSource {
  final FirebaseFirestore _firestore;
  
  FirebaseUserDataSourceImpl(this._firestore);
  
  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');
  
  @override
  Future<User> getUser(String userId) async {
    try {
      final doc = await _usersCollection.doc(userId).get();
      if (!doc.exists) {
        throw const ServerException('User not found');
      }
      final data = doc.data()!;
      data['id'] = doc.id;
      return UserDto.fromJson(data).toEntity();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<User> saveProfile(String userId, UserProfile profile) async {
    try {
      final now = DateTime.now().toIso8601String();
      final existingDoc = await _usersCollection.doc(userId).get();
      
      final data = {
        'weightKg': profile.weightKg,
        'heightCm': profile.heightCm,
        'age': profile.age,
        'gender': profile.gender?.name,
        'fitnessGoal': profile.fitnessGoal.name,
        'activityLevel': profile.activityLevel.name,
        'updatedAt': now,
      };
      
      if (!existingDoc.exists) {
        data['createdAt'] = now;
      }
      
      await _usersCollection.doc(userId).set(data, SetOptions(merge: true));
      
      return await getUser(userId);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<void> deleteUser(String userId) async {
    try {
      await _usersCollection.doc(userId).delete();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
  @override
  Future<double?> getPreviousWeight(String userId) async {
    try {
      final doc = await _usersCollection.doc(userId).get();
      if (!doc.exists) return null;
      return (doc.data()?['weightKg'] as num?)?.toDouble();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
