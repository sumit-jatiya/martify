import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllr/user_settings_controller.dart';
import '../model/user_settings_model.dart';

class UserPreferencesScreen extends ConsumerWidget {
  const UserPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(userSettingsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('App Preferences')),

      body: settingsAsync.when(
        data: (settings) => _buildForm(context, ref, settings),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }

  Widget _buildForm(BuildContext context, WidgetRef ref, UserSettingsModel settings) {
    bool isDarkMode = settings.darkMode;
    String language = settings.language;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: isDarkMode,
            onChanged: (val) {
              final updated = settings.copyWith(darkMode: val);
              ref.read(userSettingsControllerProvider.notifier).saveSettings(updated);
            },
          ),
          DropdownButtonFormField<String>(
            value: language,
            decoration: const InputDecoration(labelText: "Language"),
            items: const [
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'hi', child: Text('Hindi')),
            ],
            onChanged: (val) {
              final updated = settings.copyWith(language: val);
              ref.read(userSettingsControllerProvider.notifier).saveSettings(updated!);
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Preferences Saved!'))),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
