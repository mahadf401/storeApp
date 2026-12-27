import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:phase_2_architecture/features/auth/presentation/controllers/auth_controller.dart';
import 'package:phase_2_architecture/features/home/presentation/controllers/home_controller.dart';
import 'package:phase_2_architecture/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:phase_2_architecture/features/profile/presentation/controllers/profile_controller.dart';
import 'package:phase_2_architecture/features/profile/presentation/screens/profile_screen.dart';

import 'package:phase_2_architecture/features/store/presentation/screens/store_screen.dart';

class HomeScreen extends StatefulWidget {
  final HomeController homeController;

  const HomeScreen({
    super.key,
    required this.homeController,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch activities automatically when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.homeController.fetchActivities();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get current user directly from Provider
    final authController = context.watch<AuthController>();
    final user = authController.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.blue),
            onPressed: () {
              final profileRepo = ProfileRepositoryImpl();
              final profileController = ProfileController(profileRepository: profileRepo);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileScreen(
                    profileController: profileController,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.homeController,
        builder: (context, child) {
          if (widget.homeController.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blue),
            );
          }

          if (widget.homeController.errorMessage != null) {
            return Center(
              child: Text(
                widget.homeController.errorMessage!,
                style: const TextStyle(color: Colors.redAccent, fontSize: 16),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Back, ${user?.name ?? "User"}!',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.email ?? 'Logged in successfully',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                const Text(
                  'Recent Activities',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                // Go to Store Button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const StoreScreen()),
                    );
                  },
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text('Go to Store'),
                ),
                const SizedBox(height: 16), // Spacing between button and list

                // Activities List
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.homeController.activities.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final activity = widget.homeController.activities[index];
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                         child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  activity.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  activity.timestamp,
                                  style: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              activity.description,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}