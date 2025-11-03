import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../model/orders_model.dart';
import '../repository/admin_orders_repository.dart';

final adminOrdersControllerProvider =
StateNotifierProvider<AdminOrdersController, AsyncValue<List<AdminOrderModel>>>(
      (ref) => AdminOrdersController(ref.read(adminOrdersRepositoryProvider)),
);

class AdminOrdersController extends StateNotifier<AsyncValue<List<AdminOrderModel>>> {
  final AdminOrdersRepository _repo;

  AdminOrdersController(this._repo) : super(const AsyncLoading()) {
    _listenToOrders();
  }

  void _listenToOrders() {
    _repo.fetchOrdersStream().listen((orders) {
      state = AsyncData(orders);
    });
  }

  Future<void> updateStatus(String orderId, String status) async {
    await _repo.updateOrderStatus(orderId, status);
  }
}
