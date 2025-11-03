// lib/features/auth/repository/auth_repository.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/auth_user_model.dart';

/// Provider for dependency injection
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    FirebaseAuth.instance,
    FirebaseFirestore.instance,
  );
});

class AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepository(this._auth, this._firestore);

  /// Firestore user collection
  CollectionReference get _users => _firestore.collection('users');

  // ---------------------------------------------------------------------------
  // 🧩 EMAIL SIGNUP
  // ---------------------------------------------------------------------------
  Future<void> signUp(String email, String password, String name) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final user = AppUser(
        uid: credential.user!.uid,
        name: name.trim(),
        email: email.trim(),
      );

      await _users.doc(user.uid).set(user.toMap());
      Fluttertoast.showToast(msg: "✅ Account created successfully!");
    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(msg: "⚠️ ${e.message}");
      rethrow;
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Something went wrong during signup");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔐 EMAIL LOGIN
  // ---------------------------------------------------------------------------
  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      Fluttertoast.showToast(msg: "✅ Logged in successfully");
    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(msg: "⚠️ ${e.message}");
      rethrow;
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Login failed");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔹 GOOGLE SIGN-IN
  // ---------------------------------------------------------------------------
  Future<User?> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
        accessToken: googleAuth.accessToken,
      );

      final userCred = await _auth.signInWithCredential(credential);
      final user = userCred.user!;
      final doc = await _users.doc(user.uid).get();

      if (!doc.exists) {
        // Create Firestore user if first Google login
        final newUser = AppUser(
          uid: user.uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
          photoUrl: user.photoURL,
        );
        await _users.doc(user.uid).set(newUser.toMap());
      }

      Fluttertoast.showToast(msg: "✅ Google sign-in successful!");
      return user;
    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(msg: "⚠️ ${e.message}");
      rethrow;
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Google sign-in failed");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 📱 PHONE AUTHENTICATION
  // ---------------------------------------------------------------------------
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required Function(String, int?) codeSent,
    required Function(FirebaseAuthException) verificationFailed,
    required Function(PhoneAuthCredential) verificationCompleted,
  }) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber.trim(),
        verificationCompleted: verificationCompleted,
        verificationFailed: verificationFailed,
        codeSent: codeSent,
        codeAutoRetrievalTimeout: (_) {},
      );
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Phone verification failed");
      rethrow;
    }
  }

  // 🔹 VERIFY OTP
  Future<User?> verifyOTP(String verificationId, String smsCode) async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode.trim(),
      );

      final userCred = await _auth.signInWithCredential(credential);
      final user = userCred.user!;
      final doc = await _users.doc(user.uid).get();

      if (!doc.exists) {
        // Create Firestore record if new phone auth user
        final newUser = AppUser(
          uid: user.uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
          phone: user.phoneNumber,
        );
        await _users.doc(user.uid).set(newUser.toMap());
      }

      Fluttertoast.showToast(msg: "✅ Phone verification successful!");
      return user;
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Invalid OTP");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔐 PASSWORD RESET
  // ---------------------------------------------------------------------------
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      Fluttertoast.showToast(msg: "📩 Password reset email sent");
    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(msg: "⚠️ ${e.message}");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔓 LOGOUT
  // ---------------------------------------------------------------------------
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await GoogleSignIn().signOut();
      Fluttertoast.showToast(msg: "✅ Logged out successfully");
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Logout failed");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 👤 GET USER DATA
  // ---------------------------------------------------------------------------
  Future<AppUser?> getUser(String uid) async {
    try {
      final doc = await _users.doc(uid).get();
      if (doc.exists) {
        return AppUser.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Failed to fetch user data");
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // ✏️ UPDATE USER PROFILE
  // ---------------------------------------------------------------------------
  Future<void> updateUser(AppUser user) async {
    try {
      await _users.doc(user.uid).update(user.toMap());
      Fluttertoast.showToast(msg: "✅ Profile updated successfully");
    } catch (e) {
      Fluttertoast.showToast(msg: "⚠️ Failed to update profile");
      rethrow;
    }
  }

  // ---------------------------------------------------------------------------
  // 🔹 CURRENT FIREBASE USER (Optional Helper)
  // ---------------------------------------------------------------------------
  User? get currentFirebaseUser => _auth.currentUser;
}
