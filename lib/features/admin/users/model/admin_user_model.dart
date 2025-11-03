import 'package:cloud_firestore/cloud_firestore.dart';

class AdminUserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role; // buyer, admin, seller
  final DateTime joinedAt;
  final bool isActive;

  AdminUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.joinedAt,
    required this.isActive,
  });

  factory AdminUserModel.fromMap(Map<String, dynamic> data, String id) {
    return AdminUserModel(
      id: id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      role: data['role'] ?? 'buyer',
      joinedAt: (data['joinedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isActive: data['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'joinedAt': joinedAt,
      'isActive': isActive,
    };
  }
}
