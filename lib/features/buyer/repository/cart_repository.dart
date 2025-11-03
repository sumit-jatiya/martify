import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/cart_item_model.dart';

class CartRepository {
  final FirebaseFirestore _firestore;
  CartRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> cartRef(String uid) =>
      _firestore.collection('users').doc(uid).collection('cart');

  Future<void> addOrUpdateCartItem(String uid, CartItemModel item) async {
    await cartRef(uid).doc(item.id).set(item.toMap());
  }

  Future<void> removeCartItem(String uid, String cartItemId) async {
    await cartRef(uid).doc(cartItemId).delete();
  }

  Stream<List<CartItemModel>> watchCart(String uid) {
    return cartRef(uid).snapshots().map((snap) => snap.docs
        .map((d) => CartItemModel.fromMap(d.data(), d.id)).toList());
  }

  Future<void> clearCart(String uid) async {
    final snap = await cartRef(uid).get();
    final batch = _firestore.batch();
    for (final doc in snap.docs) batch.delete(doc.reference);
    await batch.commit();
  }
}
