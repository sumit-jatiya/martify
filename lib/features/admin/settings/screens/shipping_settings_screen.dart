// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../controller/admin_settings_controller.dart';
// import '../model/admin_settings_model.dart';
//
// class ShippingSettingsScreen extends ConsumerWidget {
//   const ShippingSettingsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final settingsAsync = ref.watch(adminSettingsControllerProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Shipping Settings')),
//       body: settingsAsync.when(
//         data: (settings) => _buildForm(context, ref, settings),
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text(e.toString())),
//       ),
//     );
//   }
//
//   Widget _buildForm(BuildContext context, WidgetRef ref, AdminSettingsModel settings) {
//     final rateController = TextEditingController(text: settings.defaultShippingRate.toString());
//     final carrierController = TextEditingController(text: settings.defaultCarrier);
//
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: ListView(
//         children: [
//           TextField(
//             controller: rateController,
//             decoration: const InputDecoration(labelText: 'Default Shipping Rate'),
//             keyboardType: TextInputType.number,
//           ),
//           TextField(controller: carrierController, decoration: const InputDecoration(labelText: 'Default Carrier')),
//
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () {
//               final updated = settings.copyWith(
//                 defaultShippingRate: double.tryParse(rateController.text) ?? 0,
//                 defaultCarrier: carrierController.text,
//               );
//               ref.read(adminSettingsControllerProvider.notifier).saveSettings(updated);
//               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Shipping settings saved!')));
//             },
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//   }
// }
