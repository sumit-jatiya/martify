// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../controller/admin_settings_controller.dart';
// import '../model/admin_settings_model.dart';
//
// class PaymentSettingsScreen extends ConsumerWidget {
//   const PaymentSettingsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final settingsAsync = ref.watch(adminSettingsControllerProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Payment Settings')),
//       body: settingsAsync.when(
//         data: (settings) => _buildForm(context, ref, settings),
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text(e.toString())),
//       ),
//     );
//   }
//
//   Widget _buildForm(BuildContext context, WidgetRef ref, AdminSettingsModel settings) {
//     final upiController = TextEditingController(text: settings.upiId);
//     final razorpayController = TextEditingController(text: settings.razorpayKey);
//     final stripeController = TextEditingController(text: settings.stripeKey);
//
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: ListView(
//         children: [
//           TextField(controller: upiController, decoration: const InputDecoration(labelText: 'UPI ID')),
//           TextField(controller: razorpayController, decoration: const InputDecoration(labelText: 'Razorpay Key')),
//           TextField(controller: stripeController, decoration: const InputDecoration(labelText: 'Stripe Key')),
//
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () {
//               final updated = settings.copyWith(
//                 upiId: upiController.text,
//                 razorpayKey: razorpayController.text,
//                 stripeKey: stripeController.text,
//               );
//               ref.read(adminSettingsControllerProvider.notifier).saveSettings(updated);
//               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment settings saved!')));
//             },
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//   }
// }
