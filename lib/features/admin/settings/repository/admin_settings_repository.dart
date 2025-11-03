import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/validators.dart';
import '../model/admin_settings_model.dart';

final adminSettingsRepositoryProvider = Provider((ref) => AdminSettingsRepository());

class AdminSettingsRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<AdminSettingsModel> fetchSettings() async {
    final doc = await _firestore
        .collection(FirebaseConstants.settingsCollection)
        .doc(FirebaseConstants.generalSettingsDoc)
        .get();

    if (!doc.exists) {
      throw Exception('Settings not found');
    }

    return AdminSettingsModel.fromMap(doc.data()!);
  }

  Future<void> updateSettings(AdminSettingsModel settings) async {
    await _firestore
        .collection(FirebaseConstants.settingsCollection)
        .doc(FirebaseConstants.generalSettingsDoc)
        .set(settings.toMap());
  }
}
