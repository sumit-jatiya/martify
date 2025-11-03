// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import '../controllers/cart_controller.dart';
// import '../model/product_model.dart';
//
// class WishlistScreen extends ConsumerWidget {
//   const WishlistScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     final wishlistAsync = ref.watch(wishlistStreamProvider);
//     final wishlistCtrl = ref.read(wishlistControllerProvider);
//     final cartCtrl = ref.read(cartControllerProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Wishlist'),
//         centerTitle: true,
//       ),
//       body: wishlistAsync.when(
//         data: (items) {
//           if (items.isEmpty) {
//             return const Center(child: Text('Your wishlist is empty ❤️'));
//           }
//
//           return ListView.builder(
//             padding: const EdgeInsets.all(8),
//             itemCount: items.length,
//             itemBuilder: (_, i) {
//               final p = items[i];
//               return Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 elevation: 2,
//                 margin: const EdgeInsets.symmetric(vertical: 6),
//                 child: ListTile(
//                   leading: ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.network(p.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
//                   ),
//                   title: Text(p.title, style: const TextStyle(fontWeight: FontWeight.w600)),
//                   subtitle: Text('₹${p.price.toStringAsFixed(2)}'),
//                   trailing: Wrap(
//                     spacing: 6,
//                     children: [
//                       IconButton(
//                         icon: const Icon(Icons.shopping_cart_outlined, color: Colors.green),
//                         tooltip: 'Add to Cart',
//                         onPressed: () async {
//                           await cartCtrl.addToCartFromProduct(uid: uid!, product: p, qty: 1);
//                           await wishlistCtrl.removeFromWishlist(uid, p.id);
//                           if (context.mounted) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text('${p.title} moved to Cart')),
//                             );
//                           }
//                         },
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
//                         tooltip: 'Remove',
//                         onPressed: () async {
//                           await wishlistCtrl.removeFromWishlist(uid!, p.id);
//                           if (context.mounted) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text('${p.title} removed from Wishlist')),
//                             );
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text('Error: $e')),
//       ),
//     );
//   }
// }
//
//
//
// /*
// * final uid = FirebaseAuth.instance.currentUser!.uid;
// final wishlistCtrl = ref.read(wishlistControllerProvider);
//
// ElevatedButton.icon(
//   icon: const Icon(Icons.favorite_border),
//   label: const Text('Add to Wishlist'),
//   onPressed: () async {
//     await wishlistCtrl.addToWishlist(uid, product);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Added to Wishlist')),
//     );
//   },
// );
// *
// *
// * final pages = [
//   const HomeScreen(),
//   const WishlistScreen(),
//   const CartScreen(),
//   const OrderScreen(),
//   const ProfileScreen(),
// ];
//
// *
// order
// *
// * Future<void> updateOrderStatus(String orderId, String newStatus) async {
//   await _firestore.collection('orders').doc(orderId).update({'status': newStatus});
// }
//
// */