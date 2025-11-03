class CartItemModel {
  final String id;       // GUID for cart item
  final String productId;
  final String title;
  final double price;
  final int quantity;
  final String imageUrl;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.imageUrl,
  });

  factory CartItemModel.fromMap(Map<String, dynamic> m, String id) {
    return CartItemModel(
      id: id,
      productId: m['productId'] ?? '',
      title: m['title'] ?? '',
      price: (m['price'] ?? 0).toDouble(),
      quantity: (m['quantity'] ?? 1),
      imageUrl: m['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'title': title,
    'price': price,
    'quantity': quantity,
    'imageUrl': imageUrl,
  };
}
