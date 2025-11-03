/*
// lib/features/auth/presentation/widgets/auth_state_listener.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:martify/features/auth/presentation/splash_screen.dart';
import 'package:martify/features/buyer/home/home_screen.dart';
import '../../../core/utils/bottom_app_bar.dart';
import '../presentation/login_screen.dart';
import 'dart:math' as math;

class AuthStateListener extends ConsumerWidget {
  const AuthStateListener({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 🔄 Custom Stylish Loader
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _BeautifulLoader();
        }

        // ✅ User logged in → Go to Home
        if (snapshot.hasData) {
          Future.delayed(const Duration(milliseconds: 300), () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const ModernBottomNav()),
            );
          });
          }

        // ❌ Not logged in → Go to Login
        return const SignInScreen();
      },
    );
  }
}

/// 🌈 Custom Loader Widget
class _BeautifulLoader extends StatefulWidget {
  const _BeautifulLoader({Key? key}) : super(key: key);

  @override
  State<_BeautifulLoader> createState() => _BeautifulLoaderState();
}

class _BeautifulLoaderState extends State<_BeautifulLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf5f5ff),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 🎨 Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF8A2BE2),
                  Color(0xFF6C63FF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🌀 Rotating loader + logo
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: _controller.value * 2 * math.pi,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.6),
                      width: 8,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.asset(
                      'assets/images/martify_logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),

          // 🌟 Text or tagline
          const Positioned(
            bottom: 60,
            child: Text(
              "Martify — Smart Shopping",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
*/



import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:martify/features/auth/presentation/login_screen.dart';
import '../../../core/utils/bottom_app_bar.dart';

class AuthStateListener extends ConsumerWidget {
  const AuthStateListener({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          Future.delayed(const Duration(milliseconds: 300), () {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          });
        }

        if (snapshot.hasData) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const ModernBottomNav()),
            );
          });
          return const _BeautifulLoader(); // loader dikha do jab tak redirect hota hai
        }


        return const SignInScreen();
      },
    );
  }
}

/// 🌈 Custom Loader Widget
class _BeautifulLoader extends StatefulWidget {
  const _BeautifulLoader({Key? key}) : super(key: key);

  @override
  State<_BeautifulLoader> createState() => _BeautifulLoaderState();
}

class _BeautifulLoaderState extends State<_BeautifulLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf5f5ff),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 🎨 Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF8A2BE2),
                  Color(0xFF6C63FF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🌀 Rotating logo loader
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: _controller.value * 2 * math.pi,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.6),
                      width: 8,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Image.asset(
                      'assets/images/martify_logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),

          // 🌟 Tagline
          const Positioned(
            bottom: 60,
            child: Text(
              "Martify — Smart Shopping",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
