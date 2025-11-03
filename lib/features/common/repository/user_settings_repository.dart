import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/user_settings_model.dart';

final userSettingsRepositoryProvider = Provider((ref) => UserSettingsRepository());

class UserSettingsRepository {
  final _firestore = FirebaseFirestore.instance;

  Future<UserSettingsModel> fetchSettings() async {
    final uid = 'currentUserUid'; // Replace with actual FirebaseAuth user id
    final doc = await _firestore.collection('gUsers').doc(uid).get();

    if (doc.exists) {
      return UserSettingsModel.fromMap(doc.data()!);
    } else {
      final defaultSettings = UserSettingsModel(
        name: '',
        email: '',
        profileImage: '',
        notificationsEnabled: true,
        darkMode: false,
        language: 'en',
        locationAccess: false,
      );
      await updateSettings(defaultSettings);
      return defaultSettings;
    }
  }

  Future<void> updateSettings(UserSettingsModel settings) async {
    final uid = 'currentUserUid';
    await _firestore.collection('gUsers').doc(uid).set(settings.toMap(), SetOptions(merge: true));
  }
}
