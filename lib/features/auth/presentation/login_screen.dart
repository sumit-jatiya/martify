// lib/features/auth/presentation/screens/sign_in_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:martify/features/auth/presentation/signup_screen.dart';
import '../../../core/widgets/custom_button.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_text_field.dart';
import 'forgot_password_screen.dart';
import 'phone_sign_in_screen.dart';

class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = TextEditingController(text: 'sumit@gmail.com');
    final password = TextEditingController(text: '123456');
    final isLoading = ref.watch(authControllerProvider);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(alignment:Alignment.topRight,child: CommonBackButton(size: 24,)),
              SizedBox(height: 150,child: Image.asset('assets/images/martify_logo.png',width: 200,height: 200,)),
              const Text("Welcome Back!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              // const SizedBox(height: 30),
              const SizedBox(height: 20),
              AuthTextField(hint: "Email", controller: email),
              const SizedBox(height: 10),
              AuthTextField(
                hint: "Password",
                controller: password,
                obscure: true,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                      );
                    },
                    child: const Text("Forgot Password?"),
                  ),
                ],
              ),

              const SizedBox(height: 10),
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
                       ()
                        {
                    ref.read(authControllerProvider.notifier).signIn(
                      email.text.trim(),
                      password.text.trim(),
                      context,
                    );
                  },
                  child:
                  // isLoading
                  //     ? const CircularProgressIndicator(color: Colors.white)
                  //     :
                  const Text("Sign In"),
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SignUpScreen()),
                  );
                },
                child: const Text("Don’t have an account? Sign Up"),
              ),
Center(child: Text('Or')),
              const SizedBox(height: 15),
              // 🔹 Google Login
             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Container(
                   decoration: BoxDecoration(

                   ),

                   child: IconButton(
                      onPressed:
                      // isLoading
                      //     ? null
                      //     :
                          () async {
                        // final user = await ref
                        //     .read(authControllerProvider.notifier)
                        //     .signInWithGoogle();
                        // if (user != null) {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     SnackBar(
                        //         content: Text('Welcome ${user.displayName}!')),

                          // );
                        // }
                      },
                      icon: Image.asset('assets/images/google.png', height: 24),
                     tooltip:  "Sign in with Google",
                    ),
                 ),
                 const SizedBox(height: 20),
                 Text(' | '),
                 // 🔹 Phone Login
                 IconButton(
                   onPressed: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                           builder: (_) => const PhoneSignInScreen()),
                     );
                   },
                   icon: const Icon(Icons.phone),
                   tooltip:  "Sign in with Phone",
                 ),
               ],
             ),

            ],
          ),
        ),
      ),
    );
  }
}
