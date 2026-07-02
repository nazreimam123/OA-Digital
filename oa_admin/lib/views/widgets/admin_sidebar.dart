import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../../controllers/auth_controller.dart';
import '../../core/constants/app_colors.dart';

class AdminSidebar extends StatelessWidget {
  final String activeRoute;

  const AdminSidebar({super.key, required this.activeRoute});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Container(
      width: 260,
      color: Colors.white,
      border: const Border(right: BorderSide(color: AppColors.border, width: 1)),
      child: Column(
        children: [
          // Logo Area
          Container(
            padding: const EdgeInsets.all(24.0),
            border: const Border(bottom: BorderSide(color: AppColors.border, width: 1)),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.dashboard, color: AppColors.primary, size: 24),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ShopElegant',
                      style: TextStyle(fontWeight: FontWeight.extrabold, fontSize: 16, color: AppColors.textPrimary),
                    ),
                    Text(
                      'Admin Console',
                      style: TextStyle(fontSize: 11, color: AppColors.textLight, fontWeight: FontWeight.bold),
                    ),
                  ],
                )
              ],
            ),
          ),

          // Menu items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              children: [
                _buildMenuItem(Icons.query_stats, 'Dashboard', AppRoutes.DASHBOARD),
                _buildMenuItem(Icons.shopping_bag_outlined, 'Products', AppRoutes.PRODUCTS),
                _buildMenuItem(Icons.receipt_long_outlined, 'Orders', AppRoutes.ORDERS),
                _buildMenuItem(Icons.people_outline, 'Customers', AppRoutes.CUSTOMERS),
                _buildMenuItem(Icons.settings_outlined, 'Settings', AppRoutes.SETTINGS),
              ],
            ),
          ),

          // Logout button
          Container(
            padding: const EdgeInsets.all(16),
            border: const Border(top: BorderSide(color: AppColors.border, width: 1)),
            child: ListTile(
              leading: const Icon(Icons.logout, color: AppColors.danger),
              title: const Text('Logout', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.bold)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              onTap: () => authController.logout(),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String route) {
    final bool isActive = activeRoute == route;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: ListTile(
        leading: Icon(icon, color: isActive ? AppColors.primary : AppColors.textSecondary),
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? AppColors.primary : AppColors.textSecondary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        selected: isActive,
        selectedTileColor: AppColors.primary.withOpacity(0.05),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        onTap: () {
          if (!isActive) Get.toNamed(route);
        },
      ),
    );
  }
}
