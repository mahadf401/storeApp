import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 👈 1. Added Provider import

import 'package:phase_2_architecture/features/auth/presentation/controllers/auth_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  // 👈 2. Clean constructor: No required parameters needed!
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 👈 3. Watch SettingsController directly from Provider
    final settingsController = context.watch<SettingsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        children: [
          // Dark Mode Toggle
          SwitchListTile(
            secondary: Icon(
               Icons.dark_mode,
              color: Colors.blue,
            ),
            title:  const Text( 'dark mode', style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Toggle app appearance mode'),
            value: settingsController.isDarkMode,
            onChanged: (bool value) {
              settingsController.toggleDarkMode(value);
            },
          ),
          const Divider(),

          // Logout Option
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Sign out and return to login screen'),
            onTap: () {
              // 👈 4. Access AuthController directly via context.read
              context.read<AuthController>().clearUserSession();

              // Pop all stacked routes back to LoginScreen
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
    );
  }
}