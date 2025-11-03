import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/product_model.dart';
import '../repository/product_repository.dart';

final productRepositoryProvider = Provider((ref) => ProductRepository(FirebaseFirestore.instance));

final productControllerProvider = FutureProvider.autoDispose<List<ProductModel>>((ref) {
  final repo = ref.watch(productRepositoryProvider);
  return repo.getAllProducts();
});
