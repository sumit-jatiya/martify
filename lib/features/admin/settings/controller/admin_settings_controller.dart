import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../model/admin_settings_model.dart';
import '../repository/admin_settings_repository.dart';

final adminSettingsControllerProvider =
StateNotifierProvider<AdminSettingsController, AsyncValue<AdminSettingsModel>>(
      (ref) => AdminSettingsController(ref.read(adminSettingsRepositoryProvider)),
);

class AdminSettingsController extends StateNotifier<AsyncValue<AdminSettingsModel>> {
  final AdminSettingsRepository _repo;

  AdminSettingsController(this._repo) : super(const AsyncValue.loading()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    try {
      final settings = await _repo.fetchSettings();
      state = AsyncValue.data(settings);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> saveSettings(AdminSettingsModel updatedSettings) async {
    await _repo.updateSettings(updatedSettings);
    state = AsyncValue.data(updatedSettings);
  }
}
