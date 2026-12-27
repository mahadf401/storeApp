import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 👈 1. Added Provider import

// Auth Imports
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/auth/presentation/screens/login_screen.dart';

// Settings Imports
import 'features/settings/data/repositories/settings_repository_impl.dart';
import 'features/settings/presentation/controllers/settings_controller.dart';

// Theme Import
import 'shared/theme/app_theme.dart';

//PRODUCT IMPORTS
import 'package:phase_2_architecture/features/store/data/repositories/product_repository_impl.dart';
import 'package:phase_2_architecture/features/store/presentation/controllers/product_controller.dart';

//cart import
import 'package:phase_2_architecture/features/cart/presentation/controllers/cart_controller.dart';

void main() {
  runApp(
    // 👈 2. Wrap the app with MultiProvider
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthController(authRepository: AuthRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final controller = SettingsController(
              settingsRepository: SettingsRepositoryImpl(),
            );
            controller.loadSettings();
            return controller;
          },
        ),
        ChangeNotifierProvider(
          create: (_) => ProductController(
            productRepository:
                ProductRepositoryImpl(), // 👈 Pass the concrete implementation here
          ),
        ),
        ChangeNotifierProvider(
      create: (_) => CartController(),
    ),
      ],
      child: const MyApp(),
    ),
  );
}

// 👈 3. Converted back to a clean StatelessWidget!
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 👈 4. Listen to settings changes directly from Provider
    final settingsController = context.watch<SettingsController>();

    return MaterialApp(
      title: 'Phase 3 Store App',
      debugShowCheckedModeBanner: false,

      // Theme Configurations
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      // Dynamic Theme Mode Switcher
      themeMode: settingsController.isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      // 👈 5. NO parameters needed anymore!
      home: const LoginScreen(),
    );
  }
}
