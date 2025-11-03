import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/product_analytics_model.dart';

final productAnalyticsRepositoryProvider =
Provider((ref) => ProductAnalyticsRepository());

class ProductAnalyticsRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<ProductAnalyticsModel> fetchProductAnalytics() async {
    try {
      final productsSnapshot = await _firestore.collection('products').get();
      final ordersSnapshot = await _firestore.collection('orders').get();

      int totalProducts = productsSnapshot.docs.length;
      int lowStockProducts = 0;
      Map<String, int> categoryCount = {};
      Map<String, int> productSalesCount = {};

      for (var product in productsSnapshot.docs) {
        final data = product.data();
        final stock = (data['stock'] ?? 0) as int;
        final category = (data['category'] ?? 'Uncategorized') as String;

        if (stock < 5) lowStockProducts++;
        categoryCount[category] = (categoryCount[category] ?? 0) + 1;
      }

      for (var order in ordersSnapshot.docs) {
        final data = order.data();
        final List items = data['items'] ?? [];

        for (var item in items) {
          final productId = item['productId'];
          final quantity = item['quantity'] ?? 0;
          if (productId != null) {
            // productSalesCount[productId] =
            //     (productSalesCount[productId] ?? 0) + quantity;
          }
        }
      }

      // Sort best sellers
      final sortedSales = productSalesCount.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      final bestSellingProducts = sortedSales.take(5).map((e) {
        final productData = productsSnapshot.docs
            .firstWhere((p) => p.id == e.key, orElse: () => productsSnapshot.docs.first);
        return {
          'name': productData['name'] ?? 'Unknown',
          'sales': e.value,
        };
      }).toList();

      return ProductAnalyticsModel(
        totalProducts: totalProducts,
        lowStockProducts: lowStockProducts,
        bestSellingProducts: bestSellingProducts,
        categoryCount: categoryCount,
      );
    } catch (e) {
      print('Error fetching product analytics: $e');
      rethrow;
    }
  }
}
