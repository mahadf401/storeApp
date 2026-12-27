import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 👈 1. Added Provider import

import 'package:phase_2_architecture/features/auth/presentation/controllers/auth_controller.dart';
import 'package:phase_2_architecture/features/settings/presentation/screens/settings_screen.dart';

import '../controllers/profile_controller.dart';

class ProfileScreen extends StatefulWidget {
  final ProfileController profileController;

  // 👈 2. Clean Constructor: Removed authController & settingsController!
  const ProfileScreen({super.key, required this.profileController});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch profile data when the screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // 👈 3. Read AuthController using context.read
      final authController = context.read<AuthController>();
      final userId = authController.currentUser?.id ?? '1';
      widget.profileController.loadProfile(userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.grey),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  // 👈 4. Clean navigation to SettingsScreen (No prop drilling!)
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.profileController,
        builder: (context, child) {
          // Handle Error popups safely
          if (widget.profileController.errorMessage != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(widget.profileController.errorMessage!),
                  backgroundColor: Colors.redAccent,
                ),
              );
              widget.profileController.clearError();
            });
          }

          if (widget.profileController.isLoading &&
              widget.profileController.profile == null) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blue),
            );
          }

          final profile = widget.profileController.profile;

          if (profile == null) {
            return const Center(child: Text('No profile data found.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/mahad.JPG'),
                ),
                const SizedBox(height: 16),
                Text(
                  profile.fullName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(profile.email, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 32),

                // Profile Details Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.phone, color: Colors.blue),
                        title: const Text('Phone Number'),
                        subtitle: Text(profile.phoneNumber),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(
                          Icons.info_outline,
                          color: Colors.blue,
                        ),
                        title: const Text('Bio'),
                        subtitle: Text(profile.bio),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(
                          Icons.calendar_today,
                          color: Colors.blue,
                        ),
                        title: const Text('Joined'),
                        subtitle: Text(profile.joinDate),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Mock Update Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: widget.profileController.isLoading
                        ? null
                        : () {
                            // Simulate an update request
                            widget.profileController.updateBio(
                              profile.id,
                              '+1 999-0000',
                              'Bio updated successfully via Clean Architecture!',
                            );
                          },
                    child: widget.profileController.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Update Profile',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
