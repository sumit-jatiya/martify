// lib/features/auth/presentation/screens/otp_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/auth_controller.dart';

class OTPScreen extends ConsumerWidget {
  final String verificationId;
  const OTPScreen({super.key, required this.verificationId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otpController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: otpController,
              decoration: const InputDecoration(labelText: "Enter OTP"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final user = await ref
                    .read(authControllerProvider.notifier)
                    .verifyOTP(verificationId, otpController.text.trim());
                if (user != null) {
                  Navigator.pop(context);
                }
              },
              child: const Text("Verify"),
            )
          ],
        ),
      ),
    );
  }
}
