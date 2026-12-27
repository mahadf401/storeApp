import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 👈 1. Added Provider import

import '../../../../shared/widgets/custom_input_field.dart';
import '../controllers/auth_controller.dart'; 
import 'register_screen.dart';

import 'package:phase_2_architecture/features/home/data/repositories/home_repository_impl.dart';
import 'package:phase_2_architecture/features/home/presentation/controllers/home_controller.dart';
import 'package:phase_2_architecture/features/home/presentation/screens/home_screen.dart';

// 👈 Notice: SettingsController import is no longer needed here!

class LoginScreen extends StatefulWidget {
  // 👈 2. Constructor parameters are completely GONE!
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formkey.currentState!.validate()) {
      // 👈 3. Use context.read<AuthController>() to call actions!
      context.read<AuthController>().login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // 👈 4. Read AuthController directly from Provider!
    final authController = context.watch<AuthController>();
    final isLoading = authController.isLoading;

    // Check for errors
    if (authController.errorMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authController.errorMessage!),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
          ),
        );
      });
    }

    // Navigation Check on Success
    if (authController.currentUser != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final homeRepository = HomeRepositoryImpl();
        final homeController = HomeController(homeRepository: homeRepository);

        Navigator.push(
          context,
          MaterialPageRoute(
            // 👈 5. Stopped passing authController and settingsController!
            builder: (context) => HomeScreen(
              homeController: homeController,
            ),
          ),
        ).then((_) {
          if (mounted) {
            context.read<AuthController>().clearUserSession();
          }
        });
      });
    }

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Welcome",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Sign in to continue your journey",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14, 
                    fontStyle: FontStyle.italic, 
                  ),
                ),
                const SizedBox(height: 32),

                CustomInputField(
                  controller: _emailController,
                  label: 'Email Address',
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter email';
                    if (!value.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                CustomInputField(
                  controller: _passwordController,
                  label: 'Password',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.length < 6) return 'Password too short';
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: isLoading ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    minimumSize: const Size(double.infinity, 54),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : const Text(
                          'Sign In',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                ),
                const SizedBox(height: 16),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        // 👈 6. No parameters passed to RegisterScreen either!
                        builder: (context) => const RegisterScreen(), 
                      ),
                    );
                  },
                  child: const Text(
                    "Don't have an account? Sign Up",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}