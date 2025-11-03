import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/admin_dashboard_model.dart';

final adminDashboardRepositoryProvider =
Provider((ref) => AdminDashboardRepository());

class AdminDashboardRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<AdminDashboardModel> fetchDashboardData() async {
    try {
      final ordersSnapshot = await _firestore.collection('orders').get();
      final usersSnapshot = await _firestore.collection('users').get();

      double totalSales = 0;
      int newOrders = 0;

      for (var doc in ordersSnapshot.docs) {
        final data = doc.data();
        totalSales += double.tryParse(data['total'].toString()) ?? 0.0;
        if ((data['status'] ?? '') == 'new') newOrders++;
      }

      return AdminDashboardModel(
        totalSales: totalSales,
        newOrders: newOrders,
        activeUsers: usersSnapshot.docs.length,
      );
    } catch (e) {
      print('Error fetching dashboard data: $e');
      rethrow;
    }
  }
}
