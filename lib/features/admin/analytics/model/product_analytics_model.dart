class ProductAnalyticsModel {
  final int totalProducts;
  final int lowStockProducts;
  final List<Map<String, dynamic>> bestSellingProducts;
  final Map<String, int> categoryCount;

  ProductAnalyticsModel({
    required this.totalProducts,
    required this.lowStockProducts,
    required this.bestSellingProducts,
    required this.categoryCount,
  });
}
