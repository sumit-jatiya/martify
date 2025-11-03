// 📁 lib/features/auth/controllers/auth_controller.dart

import 'dart:js_interop';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:martify/features/buyer/home/home_screen.dart';
import '../models/auth_user_model.dart';
import '../repository/auth_repository.dart';

/// ✅ Provider for accessing AuthController state (loading)
final authControllerProvider =
StateNotifierProvider<AuthController, AsyncValue<void>>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthController(repo);
});

class AuthController extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _repo;

  AuthController(this._repo) : super(const AsyncValue.data(null));

  // 🔹 Email Sign Up
  Future<void> signUp(String email, String password, String name) async {
    state = const AsyncValue.loading();
    try {
      await _repo.signUp(email, password, name);
      state = const AsyncValue.data(null);
      print("✅ User created & saved in Firestore");
    } catch (e, st) {
      print("❌ Signup Error: $e");
      state = AsyncValue.error(e, st);
    }
  }

  // 🔹 Email Sign In
  Future<void> signIn(String email, String password , BuildContext context) async {
    state = const AsyncValue.loading();
    try {
      await _repo.signIn(email, password);

      state = const AsyncValue.data(null);
      Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context)=> HomeScreen()));
    } catch (e, st) {
      print("❌ Signin Error: $e");
      state = AsyncValue.error(e, st);
    }
  }

  // 🔹 Google Login
  Future<User?> signInWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      final user = await _repo.signInWithGoogle();
      state = const AsyncValue.data(null);
      return user;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  // 🔹 Phone Verification Start
  Future<void> verifyPhone(
      String phone,
      Function(String, int?) codeSent,
      Function(FirebaseAuthException) verificationFailed,
      Function(PhoneAuthCredential) verificationCompleted,
      ) async {
    try {
      await _repo.verifyPhoneNumber(
        phoneNumber: phone,
        codeSent: codeSent,
        verificationFailed: verificationFailed,
        verificationCompleted: verificationCompleted,
      );
    } catch (e) {
      print("❌ Phone verification failed: $e");
    }
  }

  // 🔹 Verify OTP
  Future<User?> verifyOTP(String verificationId, String otp) async {
    state = const AsyncValue.loading();
    try {
      final user = await _repo.verifyOTP(verificationId, otp);
      state = const AsyncValue.data(null);
      return user;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  // 🔹 Send Password Reset Link
  Future<void> resetPassword(String email) async {
    state = const AsyncValue.loading();
    try {
      await _repo.sendPasswordResetEmail(email);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      print("❌ Reset Password Error: $e");
      state = AsyncValue.error(e, st);
    }
  }

  // 👤 Load Current User (from Firestore)
  Future<AppUser?> loadCurrentUser() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return null;
      return await _repo.getUser(user.uid);
    } catch (e) {
      print("⚠️ Failed to load current user: $e");
      return null;
    }
  }

  // ✏️ Update Profile
  Future<void> updateUser(AppUser updatedUser) async {
    state = const AsyncValue.loading();
    try {
      await _repo.updateUser(updatedUser);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      print("❌ Update Profile Error: $e");
      state = AsyncValue.error(e, st);
    }
  }
  Future<AppUser?> getCurrentUserData() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return null;
    return await _repo.getUser(currentUser.uid);
  }

  // 🚪 Logout
  Future<void> signOut() async {
    state = const AsyncValue.loading();
    try {
      await _repo.signOut();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
