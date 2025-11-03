import 'package:cloud_firestore/cloud_firestore.dart';

class AdminOrderModel {
  final String id;
  final String customerName;
  final String customerEmail;
  final double total;
  final String status;
  final DateTime date;

  AdminOrderModel({
    required this.id,
    required this.customerName,
    required this.customerEmail,
    required this.total,
    required this.status,
    required this.date,
  });

  factory AdminOrderModel.fromMap(Map<String, dynamic> data, String id) {
    return AdminOrderModel(
      id: id,
      customerName: data['customerName'] ?? '',
      customerEmail: data['customerEmail'] ?? '',
      total: (data['total'] is int)
          ? (data['total'] as int).toDouble()
          : (data['total'] ?? 0.0),
      status: data['status'] ?? 'pending',
      date: (data['date'] is Timestamp)
          ? (data['date'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'customerName': customerName,
      'customerEmail': customerEmail,
      'total': total,
      'status': status,
      'date': date,
    };
  }
}
