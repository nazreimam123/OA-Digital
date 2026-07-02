import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../core/routes/app_routes.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final ac = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Avatar and Name
            Obx(() => Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: const Color(0xFF6366F1).withOpacity(0.1),
                  child: const Icon(Icons.person, size: 60, color: Color(0xFF6366F1)),
                ),
                const SizedBox(height: 16),
                Text(
                  ac.user.value?.name ?? 'Guest User',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  ac.user.value?.email ?? 'guest@example.com',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            )),
            
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit Profile'),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Get.toNamed(AppRoutes.EDIT_PROFILE),
            ),
            const SizedBox(height: 32),

            // Profile Menus
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.receipt_long_outlined, color: Color(0xFF6366F1)),
                    title: const Text('My Orders'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Get.toNamed(AppRoutes.ORDERS_HISTORY),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.location_on_outlined, color: Color(0xFF6366F1)),
                    title: const Text('Saved Addresses'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Get.snackbar('Feature', 'This is a mock UI feature');
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.credit_card_outlined, color: Color(0xFF6366F1)),
                    title: const Text('Payment Methods'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Get.snackbar('Feature', 'This is a mock UI feature');
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.help_outline, color: Color(0xFF6366F1)),
                    title: const Text('Help & Support'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Get.snackbar('Feature', 'This is a mock UI feature');
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Logout button
            ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.red[100]!)),
              tileColor: Colors.red[50],
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Log Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onPressed: () => ac.logout(),
            ),
          ],
        ),
      ),
    );
  }
}
