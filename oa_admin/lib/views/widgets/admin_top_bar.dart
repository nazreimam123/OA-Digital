import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../core/constants/app_colors.dart';

class AdminTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showDrawerButton;

  const AdminTopBar({
    super.key,
    required this.title,
    this.showDrawerButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return AppBar(
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.textPrimary)),
     
      leading: showDrawerButton
          ? Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            )
          : null,
      actions: [
        // Search bar
        if (MediaQuery.of(context).size.width > 600)
          Container(
            width: 250,
            height: 40,
            margin: const EdgeInsets.only(right: 16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search dashboard...',
                prefixIcon: const Icon(Icons.search,
                    size: 18, color: AppColors.textLight),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none),
                filled: true,
                fillColor: AppColors.background,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),

        // Notifications
        IconButton(
          icon: const Icon(Icons.notifications_none_outlined),
          onPressed: () {
            Get.snackbar('Notifications', 'No new system messages.',
                snackPosition: SnackPosition.TOP);
          },
        ),
        const SizedBox(width: 8),

        // Profile Avatar
        Obx(() {
          final user = authController.adminUser.value;
          return Row(
            children: [
              if (MediaQuery.of(context).size.width > 800)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      user?.name ?? 'Admin',
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary),
                    ),
                    Text(
                      user?.role ?? 'Manager',
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.textLight),
                    ),
                  ],
                ),
              const SizedBox(width: 10),
              CircleAvatar(
                backgroundImage: NetworkImage(user?.avatarUrl ??
                    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100'),
                radius: 18,
              ),
              const SizedBox(width: 16),
            ],
          );
        }),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: AppColors.border, height: 1),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
