// lib/features/buyer/wishlist/wishlist_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/legacy.dart';

final wishlistControllerProvider =
StateNotifierProvider<WishlistController, AsyncValue<List<Map<String, dynamic>>>>((ref) {
  return WishlistController();
});

class WishlistController extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  WishlistController() : super(const AsyncValue.loading()) {
    fetchWishlist();
  }

  final _firestore = FirebaseFirestore.instance;
  final String userId = "currentUserId"; // ✅ Replace with your logged-in user ID

  Future<void> fetchWishlist() async {
    try {
      final snapshot = await _firestore
          .collection('wishlist')
          .where('userId', isEqualTo: userId)
          .get();

      final items = snapshot.docs.map((doc) => doc.data()).toList();
      state = AsyncValue.data(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addToWishlist(Map<String, dynamic> product) async {
    try {
      await _firestore.collection('wishlist').add({
        'userId': userId,
        'productId': product['id'],
        'name': product['name'],
        'price': product['price'],
        'imageUrl': product['imageUrl'],
        'addedAt': DateTime.now(),
      });
      fetchWishlist();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> removeFromWishlist(String productId) async {
    final query = await _firestore
        .collection('wishlist')
        .where('userId', isEqualTo: userId)
        .where('productId', isEqualTo: productId)
        .get();

    for (var doc in query.docs) {
      await doc.reference.delete();
    }
    fetchWishlist();
  }
}
