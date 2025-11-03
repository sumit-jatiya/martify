import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../repository/admin_users_repository.dart';
import '../model/admin_user_model.dart';

final adminUsersControllerProvider =
StateNotifierProvider<AdminUsersController, AsyncValue<List<AdminUserModel>>>(
      (ref) => AdminUsersController(ref.read(adminUsersRepositoryProvider)),
);

class AdminUsersController extends StateNotifier<AsyncValue<List<AdminUserModel>>> {
  final AdminUsersRepository _repo;

  AdminUsersController(this._repo) : super(const AsyncLoading()) {
    _listenToUsers();
  }

  void _listenToUsers() {
    _repo.fetchUsersStream().listen((users) {
      state = AsyncData(users);
    });
  }

  Future<void> changeRole(String userId, String newRole) async {
    await _repo.updateUserRole(userId, newRole);
  }

  Future<void> toggleActive(String userId, bool isActive) async {
    await _repo.toggleUserActiveStatus(userId, isActive);
  }
}
