// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import '../../../core/utils/nav_drawer.dart';
// import '../controllers/order_controller.dart';
// import '../model/order_model.dart';
// import '../model/cart_item_model.dart';
// import '../repository/order_repository.dart';
//
// class OrderScreen extends ConsumerWidget {
//   const OrderScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     if (uid == null) {
//       return const Scaffold(
//         body: Center(child: Text('Please log in to view orders.')),
//       );
//     }
//
//     final orderRepo = ref.watch(orderRepositoryProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My Orders'),
//         centerTitle: true,
//       ),
//       drawer: const CommonDrawer(),
//       body: StreamBuilder<List<OrderModel>>(
//         stream: orderRepo.watchUserOrders(uid),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(
//               child: Text(
//                 'No orders found.',
//                 style: TextStyle(fontSize: 16),
//               ),
//             );
//           }
//
//           final orders = snapshot.data!;
//
//           return ListView.builder(
//             itemCount: orders.length,
//             padding: const EdgeInsets.all(12),
//             itemBuilder: (context, index) {
//               final order = orders[index];
//               final formattedDate =
//                   '${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}';
//               return Card(
//                 elevation: 3,
//                 margin: const EdgeInsets.symmetric(vertical: 8),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: ExpansionTile(
//                   tilePadding:
//                   const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                   title: Text(
//                     "Order ID: ${order.id.substring(0, 8)}...",
//                     style: const TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("Date: $formattedDate"),
//                       Text("Total: ₹${order.total.toStringAsFixed(2)}"),
//                       Text(
//                         "Status: ${order.status}",
//                         style: TextStyle(
//                           color: _statusColor(order.status),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                   children: [
//                     ...order.items.map((item) => _OrderItemCard(item: item)),
//                     const Divider(),
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 12),
//                       child: Text(
//                         "Total Amount: ₹${order.total.toStringAsFixed(2)}",
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
//
//   Color _statusColor(String status) {
//     switch (status) {
//       case 'placed':
//         return Colors.orange;
//       case 'shipped':
//         return Colors.blue;
//       case 'delivered':
//         return Colors.green;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
// }
//
// class _OrderItemCard extends StatelessWidget {
//   final CartItemModel item;
//   const _OrderItemCard({required this.item});
//
//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: ClipRRect(
//         borderRadius: BorderRadius.circular(8),
//         child: Image.network(
//           item.imageUrl,
//           width: 60,
//           height: 60,
//           fit: BoxFit.cover,
//         ),
//       ),
//       title: Text(
//         item.title,
//         style: const TextStyle(fontWeight: FontWeight.w600),
//       ),
//       subtitle: Text("Qty: ${item.quantity}"),
//       trailing: Text(
//         "₹${(item.price * item.quantity).toStringAsFixed(2)}",
//         style: const TextStyle(fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
