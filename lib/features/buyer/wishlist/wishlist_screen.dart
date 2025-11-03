import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:lottie/lottie.dart';
import '../cart/product_detail_screen.dart';
import '../controllers/wishlist_controller.dart';
import '../controllers/cart_controller.dart'; // ✅ Make sure this exists

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistAsync = ref.watch(wishlistControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff0e0e0e) : const Color(0xfff7f8fa),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xff1a1a1a) : Colors.white,
        elevation: 0,
        centerTitle: true,
        title: ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xffF72585), Color(0xff7209B7)],
          ).createShader(bounds),
          child: const Text(
            "My Wishlist 💖",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 22,
            ),
          ),
        ),
      ),
      body: wishlistAsync.when(
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    'assets/animations/empty_heart.json',
                    height: 160,
                    repeat: true,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Your wishlist is empty 💔",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Save items you love for later!",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 330,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final p = items[index];
              return _WishlistCard(product: p);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _WishlistCard extends ConsumerStatefulWidget {
  final Map<String, dynamic> product;
  const _WishlistCard({required this.product});

  @override
  ConsumerState<_WishlistCard> createState() => _WishlistCardState();
}

class _WishlistCardState extends ConsumerState<_WishlistCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final imageUrl = p['imageUrl'] ?? '';
    final name = p['name'] ?? 'Unnamed Product';
    final price = p['price'] ?? 0;
    final description = p['description'] ?? 'No description available.';

    return GestureDetector(
      onTapDown: (_) => _animController.reverse(),
      onTapUp: (_) => _animController.forward(),
      onTapCancel: () => _animController.forward(),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: price,),
          ),
        );
      },
      child: ScaleTransition(
        scale: _animController,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🖼 Product Image
              Hero(
                tag: "wishlist_${p['productId']}",
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    height: 150,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,
                      child: Container(color: Colors.grey.shade200),
                    ),
                    errorWidget: (context, url, error) =>
                    const Icon(Icons.image_outlined, size: 60, color: Colors.grey),
                  ),
                ),
              ),

              // 📝 Product Info
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: Color(0xff333333),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "₹$price",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xffF72585),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 10),

                    // 🛒 Add to Cart + Remove Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child:TextButton.icon(
                    icon: Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  ref
                      .read(wishlistControllerProvider.notifier)
                      .removeFromWishlist(p['productId']);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Removed from wishlist 💔")),
                  );
                },
                label: Text('Add to Cart'),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextButton.icon(
                            icon: Icon(Icons.delete_outline),
                            onPressed: () {
                              ref
                                  .read(wishlistControllerProvider.notifier)
                                  .removeFromWishlist(p['productId']);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Removed from wishlist 💔")),
                              );
                            },
                  label: Text('Remove'),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

