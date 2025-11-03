// 📁 lib/bootstrap.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:martify/firebase_options.dart';
import 'core/theme/light_theme.dart';
import 'features/auth/presentation/splash_screen.dart';
import 'features/notifications/notification_handler.dart';

/// 🧩 App bootstrapper — initializes Firebase, orientation, and global providers
Future<void> bootstrap() async {
  // 🔹 Ensure Flutter engine initialized before async operations
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationHandler.initNotifications(); // ✅ add this line

  // 🔹 Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // // 🔹 Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ✅ Everything initialized — now run the app
  runApp(const ProviderScope(child: MartifyApp()));
}

/// 🏗️ Main App Widget (wrapped in Riverpod)
class MartifyApp extends ConsumerWidget {
  const MartifyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🧭 App name
      title: 'Martify',

      // 🎨 Apply global theme (from app_theme.dart)
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      // 🌓 Light/Dark auto switch (we’ll control later using provider)
      themeMode: ThemeMode.system,

      // 🏁 First screen of app
      home: const SplashScreen(),
    );
  }
}
