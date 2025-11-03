// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../controller/admin_settings_controller.dart';
// import '../model/admin_settings_model.dart';
//
// class GeneralSettingsScreen extends ConsumerWidget {
//   const GeneralSettingsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final settingsAsync = ref.watch(adminSettingsControllerProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('General Settings')),
//       body: settingsAsync.when(
//         data: (settings) => _buildForm(context, ref, settings),
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text(e.toString())),
//       ),
//     );
//   }
//
//   Widget _buildForm(BuildContext context, WidgetRef ref, AdminSettingsModel settings) {
//     final nameController = TextEditingController(text: settings.storeName);
//     final emailController = TextEditingController(text: settings.contactEmail);
//     final currencyController = TextEditingController(text: settings.currency);
//     final themeColorController = TextEditingController(text: settings.themeColor);
//
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: ListView(
//         children: [
//           TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Store Name')),
//           TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Contact Email')),
//           TextField(controller: currencyController, decoration: const InputDecoration(labelText: 'Currency')),
//           TextField(controller: themeColorController, decoration: const InputDecoration(labelText: 'Theme Color (Hex)')),
//
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () {
//               final updated = settings.copyWith(
//                 storeName: nameController.text,
//                 contactEmail: emailController.text,
//                 currency: currencyController.text,
//                 themeColor: themeColorController.text,
//               );
//               ref.read(adminSettingsControllerProvider.notifier).saveSettings(updated);
//               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('General settings saved!')));
//             },
//             child: const Text('Save'),
//           ),
//         ],
//       ),
//     );
//   }
// }
