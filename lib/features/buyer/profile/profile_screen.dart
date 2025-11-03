import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../auth/models/auth_user_model.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  AppUser? _user;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await ref.read(authControllerProvider.notifier).getCurrentUserData();
    setState(() {
      _user = user;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_user == null) {
      return const Scaffold(
        body: Center(child: Text("⚠️ No user data found")),
      );
    }

    final user = _user!;

    return Scaffold(
      appBar: AppBar(title: const Text("My Profile"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage:
              (user.photoUrl != null && user.photoUrl!.isNotEmpty)
                  ? NetworkImage(user.photoUrl!)
                  : null,
              child: (user.photoUrl == null || user.photoUrl!.isEmpty)
                  ? const Icon(Icons.person, size: 50)
                  : null,
            ),
            const SizedBox(height: 10),
            Text(
              user.name.isNotEmpty ? user.name : "Unknown User",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(user.email.isNotEmpty ? user.email : "No email available"),
            const SizedBox(height: 20),

            _buildEditableTile(
              context,
              "Phone",
              user.phone ?? "Not added",
              Icons.phone,
                  (v) => _showEditDialog(context, 'phone', v),
            ),
            _buildEditableTile(
              context,
              "Gender",
              user.gender ?? "Not selected",
              Icons.person_outline,
                  (v) => _showEditDialog(context, 'gender', v),
            ),
            _buildEditableTile(
              context,
              "Address",
              user.address ?? "Not added",
              Icons.home_outlined,
                  (v) => _showEditDialog(context, 'address', v),
            ),

            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  minimumSize: const Size(double.infinity, 50)),
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text("Logout", style: TextStyle(color: Colors.white)),
              onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditableTile(BuildContext context, String title, String value,
      IconData icon, Function(String) onEdit) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(value),
        trailing: const Icon(Icons.edit),
        onTap: () => onEdit(value),
      ),
    );
  }

  void _showEditDialog(BuildContext context, String field, String value) {
    final controller = TextEditingController(text: value);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit $field"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: field),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              final updatedUser = _user!.copyWith(
                phone: field == 'phone' ? controller.text : _user!.phone,
                gender: field == 'gender' ? controller.text : _user!.gender,
                address: field == 'address' ? controller.text : _user!.address,
              );

              await ref.read(authControllerProvider.notifier).updateUser(updatedUser);
              setState(() => _user = updatedUser);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
