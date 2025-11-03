import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repository/admin_dashboard_repository.dart';
import '../model/admin_dashboard_model.dart';

final adminDashboardProvider =
FutureProvider<AdminDashboardModel>((ref) async {
  final repo = ref.read(adminDashboardRepositoryProvider);
  return await repo.fetchDashboardData();
});
