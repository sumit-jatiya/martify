import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/utils/validators.dart';
import '../product_model.dart';

class AdminProductsRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  /// 🔹 Get all products (Stream)
  Stream<List<AdminProductModel>> getAllProducts() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => AdminProductModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// 🔹 Add product
  Future<void> addProduct(AdminProductModel product) async {
    try {
      await FirestoreCollections.productsCollection.add(product.toMap());
    } catch (e) {
      throw Exception("Failed to add product: $e");
    }
  }

  /// 🔹 Update product
  Future<void> updateProduct(AdminProductModel product) async {
    await _firestore
        .collection(_collection)
        .doc(product.id)
        .update(product.toMap());
  }

  /// 🔹 Delete product
  Future<void> deleteProduct(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }
}
