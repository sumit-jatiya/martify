import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repository/product_analytics_repository.dart';
import '../model/product_analytics_model.dart';

final productAnalyticsProvider =
FutureProvider<ProductAnalyticsModel>((ref) async {
  final repo = ref.read(productAnalyticsRepositoryProvider);
  return await repo.fetchProductAnalytics();
});
