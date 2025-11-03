// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../../core/utils/nav_drawer.dart';
// import '../controllers/cart_controller.dart';
// import '../controllers/order_controller.dart';
//
// class CartScreen extends ConsumerWidget {
//   const CartScreen({super.key});
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     final cartAsync = ref.watch(cartStreamProvider);
//     final cartCtrl = ref.read(cartControllerProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Cart')),
//       drawer: const CommonDrawer(),
//       body: cartAsync.when(
//         data: (items) {
//           if (items.isEmpty) return const Center(child: Text('Cart empty'));
//           final total = items.fold<double>(0, (p, e) => p + e.price * e.quantity);
//           return Column(
//             children: [
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: items.length,
//                   itemBuilder: (_, i) => ListTile(
//                     leading: Image.network(items[i].imageUrl, width: 60, height: 60, fit: BoxFit.cover),
//                     title: Text(items[i].title),
//                     subtitle: Text('₹${items[i].price} x ${items[i].quantity}'),
//                     trailing: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         IconButton(icon: Icon(Icons.remove), onPressed: () => cartCtrl.decreaseQty(uid!, items[i])),
//                         IconButton(icon: Icon(Icons.add), onPressed: () => cartCtrl.increaseQty(uid!, items[i])),
//                         IconButton(icon: Icon(Icons.delete), onPressed: () => cartCtrl.removeItem(uid!, items[i].id)),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Text('Total: ₹${total.toStringAsFixed(2)}'),
//                     const SizedBox(height: 8),
//                     ElevatedButton(
//                       onPressed: () async {
//                         // Prepare shipping placeholder
//                         final shipping = {'address': 'User address'};
//                         final orderCtrl = ref.read(orderControllerProvider);
//                         await orderCtrl.placeOrder(uid: uid!, items: items, shipping: shipping);
//                         await ref.read(cartRepositoryProvider).clearCart(uid);
//                         if (context.mounted) {
//                           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed')));
//                         }
//                       },
//                       child: const Text('Place Order'),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           );
//         },
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text('Error: $e')),
//       ),
//     );
//   }
// }
