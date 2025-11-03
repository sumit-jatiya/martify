// lib/features/auth/presentation/screens/sign_up_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:martify/core/widgets/custom_button.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_text_field.dart';

class SignUpScreen extends ConsumerWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = TextEditingController(text: 'Sumit Jatiya');
    final email = TextEditingController(text: 'sumit@gmail.com');
    final password = TextEditingController(text: '123456');
    final isLoading = ref.watch(authControllerProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(alignment: Alignment.topRight,child: CommonBackButton()),
              SizedBox(height: 150,child: Image.asset('assets/images/martify_logo.png',width: 200,height: 200,)),

              const Text("Create an Account",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              AuthTextField(hint: "Full Name", controller: name),
              const SizedBox(height: 10),
              AuthTextField(hint: "Email", controller: email),
              const SizedBox(height: 10),
              AuthTextField(hint: "Password", controller: password, obscure: true),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                  ),
                  onPressed:
                  // isLoading
                  //     ? null
                  //     :
                      () {
                    ref.read(authControllerProvider.notifier).signUp(
                      email.text.trim(),
                      password.text.trim(),
                      name.text.trim(),
                    );
                  },
                  child:
                 /* isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      :*/ const Text("Sign Up"),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Already have an account? Sign In"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
