/*
// lib/features/buyer/home/home_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:martify/features/buyer/screens/cart_screen.dart';
import '../../../core/utils/nav_drawer.dart';
import '../../buyer/cart/cart_screen.dart';

/// Local lightweight product view used only for UI (does not require ProductModel)
class ProductView {
  final String id;
  final String name;
  final double price;
  final String category;
  final String imageUrl;
  final double rating;

  ProductView({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.rating,
  });
}

/// Stream provider that converts Firestore docs into ProductView objects
final firebaseProductsProvider =
StreamProvider<List<ProductView>>((ref) {
  final snapshots = FirebaseFirestore.instance.collection('products').snapshots();
  return snapshots.map((query) {
    return query.docs.map((doc) {
      final data = doc.data() as Map<String, dynamic>? ?? {};

      // read fields with fallbacks so missing keys don't crash
      final name = (data['name'] ?? data['title'] ?? data['productName'] ?? 'Unnamed Product').toString();
      final category = (data['category'] ?? data['cat'] ?? 'Uncategorized').toString();
      final imageUrl = (data['imageUrl'] ?? data['image'] ?? data['images'] is List
          ? (data['images'] as List).isNotEmpty ? (data['images'] as List)[0] : ''
          : '')
          .toString();
      final priceRaw = data['price'] ?? data['cost'] ?? 0;
      final ratingRaw = data['rating'] ?? data['avgRating'] ?? data['score'] ?? 0;

      double price;
      if (priceRaw is num) {
        price = priceRaw.toDouble();
      } else {
        price = double.tryParse(priceRaw.toString()) ?? 0.0;
      }

      double rating;
      if (ratingRaw is num) {
        rating = ratingRaw.toDouble();
      } else {
        rating = double.tryParse(ratingRaw.toString()) ?? 0.0;
      }

      return ProductView(
        id: doc.id,
        name: name,
        price: price,
        category: category,
        imageUrl: imageUrl,
        rating: rating,
      );
    }).toList();
  });
});

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';
  String sortOption = 'Newest';

  final List<String> _categories = [
    'All',
    'Electronics',
    'Fashion',
    'Home',
    'Beauty',
    'Sports'
  ];

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(firebaseProductsProvider);

    return Scaffold(
      drawer: const CommonDrawer(),
      appBar: AppBar(
        elevation: 0,
        title: const Text('Martify'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search products, e.g. 'shirt', 'earbuds'...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                isDense: true,
                fillColor: Theme.of(context).colorScheme.surfaceVariant,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              onChanged: (v) => setState(() => searchQuery = v.trim().toLowerCase()),
            ),
          ),

          // Category chips & sort
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, idx) {
                        final cat = _categories[idx];
                        final selected = selectedCategory == cat;
                        return ChoiceChip(
                          label: Text(cat),
                          selected: selected,
                          onSelected: (_) => setState(() => selectedCategory = cat),
                          selectedColor: Theme.of(context).colorScheme.primaryContainer,
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemCount: _categories.length,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.sort),
                  onSelected: (v) => setState(() => sortOption = v),
                  itemBuilder: (ctx) => const [
                    PopupMenuItem(value: 'Newest', child: Text('Newest')),
                    PopupMenuItem(value: 'PriceLow', child: Text('Price: Low → High')),
                    PopupMenuItem(value: 'PriceHigh', child: Text('Price: High → Low')),
                    PopupMenuItem(value: 'Rating', child: Text('Top Rated')),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Banner (replace with carousel if you want)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: 140,
                color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
                child: Center(
                  child: Text(
                    'Big Deals • Save up to 60% • Free Shipping',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Product grid
          Expanded(
            child: productsAsync.when(
              data: (products) {
                // apply filters
                final filtered = products.where((p) {
                  final matchesCategory = selectedCategory == 'All' ? true : p.category.toLowerCase() == selectedCategory.toLowerCase();
                  final matchesSearch = searchQuery.isEmpty ? true : p.name.toLowerCase().contains(searchQuery);
                  return matchesCategory && matchesSearch;
                }).toList();

                // sort
                if (sortOption == 'PriceLow') {
                  filtered.sort((a, b) => a.price.compareTo(b.price));
                } else if (sortOption == 'PriceHigh') {
                  filtered.sort((a, b) => b.price.compareTo(a.price));
                } else if (sortOption == 'Rating') {
                  filtered.sort((a, b) => b.rating.compareTo(a.rating));
                } // 'Newest' keeps Firestore order

                if (filtered.isEmpty) {
                  return const Center(child: Text("No products found for your search"));
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 270,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final p = filtered[index];

                    // If you have a ProductCard that expects a certain model, either:
                    // - modify ProductCard to accept ProductView, OR
                    // - create a small adapter here to pass fields ProductCard expects.
                    //
                    // Example simple card:
                    return _SimpleProductCard(product: p);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text('Failed to load products: $e')),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simple attractive product card for ProductView (replace with your ProductCard if available)
class _SimpleProductCard extends StatelessWidget {
  final ProductView product;
  const _SimpleProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // navigate to product detail
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // image
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: product.imageUrl.isNotEmpty
                    ? Image.network(product.imageUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 60))
                    : Container(
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  child: const Icon(Icons.image, size: 60),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('₹${product.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Row(children: [
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(product.rating.toStringAsFixed(1)),
                      ]),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:martify/core/utils/admin_app_bar.dart';
import 'package:martify/features/admin/dashboard/dashboard_screen.dart';
import 'package:martify/features/buyer/profile/profile_screen.dart';
import 'package:martify/features/buyer/wishlist/wishlist_screen.dart';
import 'package:martify/features/common/screens/user_preferences_screen.dart';
import '../../../core/utils/nav_drawer.dart';
import '../cart/product_detail_screen.dart';
import '../controllers/wishlist_controller.dart';
import '../wishlist/favorite_button.dart';

/// Product Model
class ProductModel {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final double rating;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.rating,
  });

  factory ProductModel.fromMap(Map<String, dynamic> data, String id) {
    return ProductModel(
      id: id,
      name: (data['name'] ?? 'Unnamed Product').toString(),
      category: (data['category'] ?? 'Uncategorized').toString(),
      imageUrl: data['imageUrl']?.toString() ?? '',
      price: double.tryParse(data['price']?.toString() ?? '0') ?? 0,
      rating: double.tryParse(data['rating']?.toString() ?? '0') ?? 0,
    );
  }
}

/// Provider to fetch products
final firebaseProductsProvider = StreamProvider<List<ProductModel>>((ref) {
  return FirebaseFirestore.instance.collection('products').snapshots().map(
        (snapshot) {
      return snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data(), doc.id))
          .toList();
    },
  );
});

/// Main Home Screen
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String searchQuery = '';
  String selectedCategory = 'All';
  final List<String> categories = [
    'All',
    'Clothing',
    'Electronics',
    'Beauty',
    'Home',
    'Sports',
    'Shoes',
    'Toys',
  ];

  final List<String> bannerImages = [
    'https://imgs.search.brave.com/7et0m1IdXhOMzyGJ3E2QgXRLCYPgL23SAX2rKmI2gi0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9jZG4u/ZHJpYmJibGUuY29t/L3VzZXJ1cGxvYWQv/MjQ2NTcyMTcvZmls/ZS9vcmlnaW5hbC05/MmMyNTk4OGE1NDI4/ZjQ0MzJlZDQ4ZDVi/MmQ0YTQ3Mi5wbmc_/Zm9ybWF0PXdlYnAm/cmVzaXplPTQwMHgz/MDAmdmVydGljYWw9/Y2VudGVy',
    'https://imgs.search.brave.com/N8i4lAZf6uD8m-zMIdLJbzUZwZ2eneUyIFo23HDVysE/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly90My5m/dGNkbi5uZXQvanBn/LzA0LzY1LzQ2LzUy/LzM2MF9GXzQ2NTQ2/NTI1NF8xcE45TUdy/QTgzMWlkRDZ6SUJM/N3E4cm5aWnBVQ1FU/eS5qcGc',
    'https://imgs.search.brave.com/izOuHTDq7cpG2ubaa3oZqydr1qHp-1fJTBrpvmFNVv8/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9jZG4u/ZHJpYmJibGUuY29t/L3VzZXJ1cGxvYWQv/ODc3Njc2NS9maWxl/L29yaWdpbmFsLTM0/MzE2YzQ4NjhmNjI2/YmJkMmE0YzZmYjQ3/Y2NiMjJjLnBuZz9m/b3JtYXQ9d2VicCZy/ZXNpemU9NDAweDMw/MCZ2ZXJ0aWNhbD1j/ZW50ZXI'
  ];

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(firebaseProductsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      appBar: PreferredSize(

        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
          child: AppBar(
            automaticallyImplyLeading: false, // ⛔ removes back arrow

            elevation: 0,
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            title: SizedBox(
              height: 150,
              child: Image.asset(
                'assets/images/martify_logo.png',
                width: 110,
                height: 200,
              ),
            ),
            centerTitle: false,
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) => const WishlistScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.favorite_outline),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) => const AdminAppBar(),
                    ),
                  );
                },
                icon: const Icon(Icons.notifications_active_outlined),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (BuildContext context) => const ProfileScreen(),
                    ),
                  );
                },
                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  backgroundImage: const NetworkImage(
                    'https://imgs.search.brave.com/O88D8eui7SyKTTvEujHXchPdOgewJSBE13h5fdJuBH8/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9hdmF0/YXIuaXJhbi5saWFy/YS5ydW4vcHVibGlj/LzQ5',
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
            ],
          ),
        ),
      ),


      // // 🔥 Floating AI Search or Voice button
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context)=> SmartAssistantScreen()));
      //   },
      //   backgroundColor: const Color(0xFF6C63FF),
      //   child: const Icon(Icons.mic, color: Colors.white),
      // ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            _buildBannerCarousel(),
            const SizedBox(height: 10),
            _buildCategoryChips(),
            const SizedBox(height: 10),
            _buildSectionTitle("✨ Recommended for You"),
            productsAsync.when(
              data: (products) => _buildProductGrid(products),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text("Error: $e")),
            ),
            const SizedBox(height: 20),
            _buildAIAssistantCard(),
          ],
        ),
      ),
    );
  }

  /// 🔍 Search Bar
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search anything…',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            suffixIcon: const Icon(Icons.tune_rounded, color: Colors.purple),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          onChanged: (v) => setState(() => searchQuery = v),
        ),
      ),
    );
  }

  /// 🖼️ Carousel Slider
  Widget _buildBannerCarousel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CarouselSlider(
          options: CarouselOptions(
            height: 160,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
          ),
          items: bannerImages
              .map((url) => CachedNetworkImage(
            imageUrl: url,
            fit: BoxFit.cover,
            width: double.infinity,
          ))
              .toList(),
        ),
      ),
    );
  }

  /// 🏷️ Category Chips
  Widget _buildCategoryChips() {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, i) {
          final isSelected = selectedCategory == categories[i];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(categories[i]),
              selected: isSelected,
              selectedColor: const Color(0xFF6C63FF),
              backgroundColor: Colors.grey.shade200,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
              onSelected: (_) => setState(() => selectedCategory = categories[i]),
            ),
          );
        },
      ),
    );
  }

  /// 🧩 Product Grid
  Widget _buildProductGrid(List<ProductModel> products) {
    final filtered = products
        .where((p) =>
    (selectedCategory == 'All' || p.category == selectedCategory) &&
        p.name.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          children: [
            Lottie.asset('assets/animations/empty_wishlist.json', width: 150),
            const Text("No items found 😕",
                style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.all(12),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 280,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: filtered.length,
      itemBuilder: (context, i) => _buildProductCard(filtered[i]),
    );
  }

  /// 🛍️ Product Card
  Widget _buildProductCard(ProductModel product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                child: CachedNetworkImage(
                  imageUrl: product.imageUrl,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: FavoriteButton(product: product),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black87),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                "₹${product.price.toStringAsFixed(2)}",
                style: const TextStyle(
                    color: Colors.purple, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  const Icon(Icons.star, size: 14, color: Colors.amber),
                  Text(
                    product.rating.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🧠 AI Shopping Assistant Section
  Widget _buildAIAssistantCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C63FF), Color(0xFFE040FB)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "🤖 Smart Shopping Assistant",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Ask for product recommendations, best deals, or trends powered by AI!",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }
}
