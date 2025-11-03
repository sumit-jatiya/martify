class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final int stock;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.stock,
  });

  factory ProductModel.fromMap(Map<String, dynamic> m, String id) {
    return ProductModel(
      id: id,
      title: m['title'] ?? '',
      description: m['description'] ?? '',
      price: (m['price'] ?? 0).toDouble(),
      imageUrl: m['imageUrl'] ?? '',
      category: m['category'] ?? '',
      stock: (m['stock'] ?? 0),
    );
  }

  Map<String, dynamic> toMap() => {
    'title': title,
    'description': description,
    'price': price,
    'imageUrl': imageUrl,
    'category': category,
    'stock': stock,
  };
}
