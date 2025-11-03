import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/utils/nav_drawer.dart';
import '../controller/product_analytics_controller.dart';

class ProductAnalyticsScreen extends ConsumerWidget {
  const ProductAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analytics = ref.watch(productAnalyticsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Analytics"),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: const CommonDrawer(),
      body: analytics.when(
        data: (data) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatCard("Total Products", data.totalProducts.toString(), Icons.store),
              _buildStatCard("Low Stock Products", data.lowStockProducts.toString(), Icons.warning_amber_rounded),
              const SizedBox(height: 20),
              const Text("📊 Category Distribution", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _buildCategoryChart(data.categoryCount),
              const SizedBox(height: 20),
              const Text("🔥 Best Selling Products", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...data.bestSellingProducts.map((p) => ListTile(
                leading: const Icon(Icons.star, color: Colors.orange),
                title: Text(p['name']),
                trailing: Text("${p['sales']} sold"),
              )),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildCategoryChart(Map<String, int> categoryCount) {
    final total = categoryCount.values.fold<int>(0, (sum, val) => sum + val);
    if (total == 0) return const Text("No data available");

    final sections = categoryCount.entries.map((e) {
      final percentage = (e.value / total) * 100;
      return PieChartSectionData(
        color: Colors.primaries[categoryCount.keys.toList().indexOf(e.key) % Colors.primaries.length],
        value: e.value.toDouble(),
        title: "${e.key}\n${percentage.toStringAsFixed(1)}%",
        radius: 50,
        titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
      );
    }).toList();

    return SizedBox(
      height: 220,
      child: PieChart(PieChartData(
        sections: sections,
        centerSpaceRadius: 30,
        sectionsSpace: 2,
      )),
    );
  }
}
