// lib/main.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:martify/core/theme/light_theme.dart';
import 'package:martify/features/auth/presentation/splash_screen.dart';
import 'package:martify/features/common/controllr/user_settings_controller.dart';
import 'firebase_options.dart';
import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 👇 Temporary line for iOS-style testing on Android / Chrome
  debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

  if (kIsWeb) {
    print('Running on Web');
  } else {
    print('Running on non-Web (Android/iOS)');
  }

  runApp(const ProviderScope(child: MyApp()));
}

/*
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 👇 pass DefaultFirebaseOptions.currentPlatform always!
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await NotificationHandler.initNotifications(); // ✅ add this line

  runApp(const ProviderScope(child: MyApp()));
}
*/

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  // await NotificationHandler.initNotifications(); // ✅ add this line

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    FlutterError.onError = (FlutterErrorDetails details) {
      if (details.exceptionAsString().contains('setState() called after dispose()')) {
        // Ignore this specific error
        debugPrint('⚠️ Ignored: setState() called after dispose()');
      } else {
        FlutterError.presentError(details);
      }
    };


      final themeMode = ref.watch(userSettingsControllerProvider);
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Martify',
      theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkThem
      // e,

      home: const SplashScreen(),
    );
  }
}
