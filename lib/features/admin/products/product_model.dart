class AdminProductModel {
  final String id;
  final String name;
  final double price;
  final int stock;
  final String imageUrl;
  final String category;
  final String description;

  AdminProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.imageUrl,
    required this.category,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'stock': stock,
      'imageUrl': imageUrl,
      'category': category,
      'description': description,
    };
  }

  factory AdminProductModel.fromMap(Map<String, dynamic> map, String id) {
    return AdminProductModel(
      id: id,
      name: map['name'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      stock: (map['stock'] ?? 0).toInt(),
      imageUrl: map['imageUrl'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
    );
  }
}
