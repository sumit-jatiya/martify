import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../model/user_settings_model.dart';
import '../repository/user_settings_repository.dart';

final userSettingsControllerProvider = StateNotifierProvider<UserSettingsController, AsyncValue<UserSettingsModel>>(
      (ref) => UserSettingsController(ref.read(userSettingsRepositoryProvider)),
);

class UserSettingsController extends StateNotifier<AsyncValue<UserSettingsModel>> {
  final UserSettingsRepository _repo;

  UserSettingsController(this._repo) : super(const AsyncLoading()) {
    loadUserSettings();
  }

  Future<void> loadUserSettings() async {
    try {
      final data = await _repo.fetchSettings();
      state = AsyncData(data);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> saveSettings(UserSettingsModel settings) async {
    await _repo.updateSettings(settings);
    state = AsyncData(settings);
  }
}
