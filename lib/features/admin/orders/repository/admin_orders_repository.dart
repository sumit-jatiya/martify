import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/orders_model.dart';

final adminOrdersRepositoryProvider = Provider((ref) => AdminOrdersRepository());

class AdminOrdersRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<AdminOrderModel>> fetchOrdersStream() {
    return _firestore.collection('orders').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        try {
          return AdminOrderModel.fromMap(doc.data(), doc.id);
        } catch (e) {
          print('❌ Error parsing order ${doc.id}: $e');
          return AdminOrderModel(
            id: doc.id,
            customerName: 'Error',
            customerEmail: '',
            total: 0,
            status: 'error',
            date: DateTime.now(),
          );
        }
      }).toList();
    });
  }


  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    await _firestore.collection('orders').doc(orderId).update({'status': newStatus});
  }

  Future<AdminOrderModel> fetchOrderById(String id) async {
    final doc = await _firestore.collection('orders').doc(id).get();
    return AdminOrderModel.fromMap(doc.data()!, doc.id);
  }
}
