// lib/features/buyer/order/order_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';

import '../model/order_model.dart';
import '../repository/order_repository.dart';

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return OrderRepository();
});

final orderControllerProvider =
StateNotifierProvider<OrderController, AsyncValue<void>>((ref) {
  final repo = ref.watch(orderRepositoryProvider);
  return OrderController(repo);
});

class OrderController extends StateNotifier<AsyncValue<void>> {
  final OrderRepository _repository;
  OrderController(this._repository) : super(const AsyncData(null));

  Future<void> placeOrder({
    required String userId,
    required String productId,
    required String productName,
    required double price,
    required int quantity,
    required String imageUrl,
  }) async {
    state = const AsyncLoading();
    final order = OrderModel(
      id: const Uuid().v4(),
      userId: userId,
      productId: productId,
      productName: productName,
      price: price,
      quantity: quantity,
      imageUrl: imageUrl,
      status: 'Pending',
      createdAt: DateTime.now(),
    );

    try {
      await _repository.placeOrder(order);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
