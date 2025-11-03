import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/admin_user_model.dart';

final adminUsersRepositoryProvider = Provider((ref) => AdminUsersRepository());

class AdminUsersRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<AdminUserModel>> fetchUsersStream() {
    return _firestore.collection('users').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return AdminUserModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<AdminUserModel> fetchUserById(String userId) async {
    final doc = await _firestore.collection('users').doc(userId).get();
    return AdminUserModel.fromMap(doc.data()!, doc.id);
  }

  Future<void> updateUserRole(String userId, String newRole) async {
    await _firestore.collection('users').doc(userId).update({'role': newRole});
  }

  Future<void> toggleUserActiveStatus(String userId, bool isActive) async {
    await _firestore.collection('users').doc(userId).update({'isActive': isActive});
  }
}
