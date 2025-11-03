import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/nav_drawer.dart';
import '../cart/cart_screen.dart';
import '../home/home_screen.dart';
import '../orders/checkout_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CommonDrawer(),
      appBar: AppBar(
        title: Text(product.name),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Product Image
            Hero(
              tag: product.id,
              child: Container(
                height: 320,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  image: product.imageUrl.isNotEmpty
                      ? DecorationImage(
                    image: NetworkImage(product.imageUrl),
                    fit: BoxFit.cover,
                  )
                      : null,
                ),
                child: product.imageUrl.isEmpty
                    ? const Center(child: Icon(Icons.image_not_supported, size: 60, color: Colors.grey))
                    : null,
              ),
            ),

            const SizedBox(height: 16),

            // 🏷️ Product Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        product.category,
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 📝 Product Description (Dummy Placeholder)
                  const Text(
                    'Product Description',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "This is a premium quality product carefully crafted for Martify customers. "
                        "It is perfect for daily use, designed with attention to detail and made from durable materials.",
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700, height: 1.4),
                  ),

                  const SizedBox(height: 20),

                  // ✅ Highlights
                  const Text(
                    'Highlights',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      _HighlightItem(icon: Icons.check_circle_outline, text: 'High quality materials'),
                      _HighlightItem(icon: Icons.check_circle_outline, text: 'Best price guaranteed'),
                      _HighlightItem(icon: Icons.check_circle_outline, text: 'Fast & secure delivery'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // 🛒 Add to Cart + Buy Now Buttons
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Row(
          children: [

        Expanded(
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () async {
          try {
            final cartRef = FirebaseFirestore.instance.collection('cart');

            // Create a product entry to add to Firestore
            await cartRef.add({
              'name': product.name,
              'price': product.price,
              'imageUrl': product.imageUrl,
              'quantity': 1,
              'productId': product.id,
              'createdAt': FieldValue.serverTimestamp(),
            });

            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("✅ Product added to cart")),
              );
            }
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ Failed to add to cart: $e")),
            );
          }
        },
        icon: const Icon(Icons.shopping_cart_outlined),
        label: const Text('Add to Cart', style: TextStyle(fontSize: 16)),
      ),
    ),

    const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CheckoutScreen(
                        userId: "currentUserId", // ✅ replace with your logged-in user ID
                        productId: product.id,
                        productName: product.name,
                        price: product.price,
                        imageUrl: product.imageUrl,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.flash_on),
                label: const Text('Buy Now', style: TextStyle(fontSize: 16)),
              ),
            ),


          ],
        ),
      ),
    );
  }
}

/// 🌟 Small reusable widget for highlights
class _HighlightItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _HighlightItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, color: Colors.green, size: 18),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
