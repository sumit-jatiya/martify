import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/utils/validators.dart';
import '../product_model.dart';
import '../repository/admin_products_repository.dart';

/// Repository Provider
final adminProductsRepositoryProvider =
Provider((ref) => AdminProductsRepository());

/// 🔹 Stream Provider for products list
final adminProductsProvider =
StreamProvider<List<AdminProductModel>>((ref) async* {
  final repo = ref.watch(adminProductsRepositoryProvider);
  yield* repo.getAllProducts();
});

/// 🔹 Add/Edit/Delete Controller
final adminProductsControllerProvider =
StateNotifierProvider<AdminProductsController, AsyncValue<void>>((ref) {
  final repo = ref.watch(adminProductsRepositoryProvider);
  return AdminProductsController(repo);
});

class AdminProductsController extends StateNotifier<AsyncValue<void>> {
  final AdminProductsRepository _repo;

  AdminProductsController(this._repo) : super(const AsyncData(null));

  Future<void> addProduct(AdminProductModel product) async {
    try {
      print('🔥 Repository called: ${product.toMap()}');
      await FirestoreCollections.productsCollection.add(product.toMap());
      print('✅ Product added successfully');
    } catch (e) {
      print('❌ Error in repository: $e');
      throw Exception("Failed to add product: $e");
    }
  }

  Future<void> updateProduct(AdminProductModel product) async {
    state = const AsyncLoading();
    try {
      await _repo.updateProduct(product);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> deleteProduct(String id) async {
    state = const AsyncLoading();
    try {
      await _repo.deleteProduct(id);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
