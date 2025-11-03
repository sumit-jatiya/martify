import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/product_model.dart';

class ProductRepository {
  final FirebaseFirestore _firestore;
  ProductRepository(this._firestore);

  // fetch all
  Future<List<ProductModel>> getAllProducts() async {
    final snap = await _firestore.collection('products').get();
    return snap.docs.map((d) => ProductModel.fromMap(d.data(), d.id)).toList();
  }

  // get single
  Future<ProductModel?> getProductById(String id) async {
    final d = await _firestore.collection('products').doc(id).get();
    if (!d.exists) return null;
    return ProductModel.fromMap(d.data()!, d.id);
  }
}
