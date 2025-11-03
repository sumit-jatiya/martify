import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../model/product_model.dart';
import '../repository/cart_repository.dart';
import '../model/cart_item_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

final cartRepositoryProvider = Provider((ref) => CartRepository(FirebaseFirestore.instance));

final cartStreamProvider = StreamProvider.autoDispose<List<CartItemModel>>((ref) {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return const Stream.empty();
  final repo = ref.watch(cartRepositoryProvider);
  return repo.watchCart(uid);
});

final cartControllerProvider = Provider((ref) {
  final repo = ref.watch(cartRepositoryProvider);
  final uuid = const Uuid();
  return CartController(repo, uuid);
});

class CartController {
  final CartRepository _repo;
  final Uuid _uuid;
  CartController(this._repo, this._uuid);

  Future<void> addToCartFromProduct({required String uid, required ProductModel product, int qty = 1}) async {
    final id = _uuid.v4(); // new cart item id (GUID)
    final item = CartItemModel(
      id: id,
      productId: product.id,
      title: product.title,
      price: product.price,
      quantity: qty,
      imageUrl: product.imageUrl,
    );
    await _repo.addOrUpdateCartItem(uid, item);
  }

  Future<void> increaseQty(String uid, CartItemModel item) async {
    final updated = CartItemModel(
      id: item.id,
      productId: item.productId,
      title: item.title,
      price: item.price,
      quantity: item.quantity + 1,
      imageUrl: item.imageUrl,
    );
    await _repo.addOrUpdateCartItem(uid, updated);
  }

  Future<void> decreaseQty(String uid, CartItemModel item) async {
    if (item.quantity <= 1) {
      await _repo.removeCartItem(uid, item.id);
    } else {
      final updated = CartItemModel(
        id: item.id,
        productId: item.productId,
        title: item.title,
        price: item.price,
        quantity: item.quantity - 1,
        imageUrl: item.imageUrl,
      );
      await _repo.addOrUpdateCartItem(uid, updated);
    }
  }

  Future<void> removeItem(String uid, String cartItemId) => _repo.removeCartItem(uid, cartItemId);
}
