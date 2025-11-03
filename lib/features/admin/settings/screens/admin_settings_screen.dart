import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controller/admin_settings_controller.dart';
import '../model/admin_settings_model.dart';

class AdminSettingsScreen extends ConsumerWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(adminSettingsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Settings')),
      body: settingsAsync.when(
        data: (settings) => _buildForm(context, ref, settings),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }

  Widget _buildForm(BuildContext context, WidgetRef ref, AdminSettingsModel settings) {
    final nameController = TextEditingController(text: settings.storeName);
    final emailController = TextEditingController(text: settings.contactEmail);
    final currencyController = TextEditingController(text: settings.currency);
    final upiController = TextEditingController(text: settings.upiId);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Store Name')),
          TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Contact Email')),
          TextField(controller: currencyController, decoration: const InputDecoration(labelText: 'Currency')),
          TextField(controller: upiController, decoration: const InputDecoration(labelText: 'UPI ID')),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final updated = AdminSettingsModel(
                storeName: nameController.text,
                contactEmail: emailController.text,
                currency: currencyController.text,
                themeColor: settings.themeColor,
                upiId: upiController.text,
                razorpayKey: settings.razorpayKey,
                stripeKey: settings.stripeKey,
                defaultShippingRate: settings.defaultShippingRate,
                defaultCarrier: settings.defaultCarrier,
              );
              ref.read(adminSettingsControllerProvider.notifier).saveSettings(updated);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings Saved!')));
            },
            child: const Text('Save Settings'),
          )
        ],
      ),
    );
  }
}
