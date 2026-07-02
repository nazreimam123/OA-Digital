import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/admin_sidebar.dart';
import '../widgets/admin_top_bar.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import '../../core/routes/app_routes.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.put(SettingsController());

    return Scaffold(
      drawer: ResponsiveLayout.isDesktop(context) ? null : const Drawer(child: AdminSidebar(activeRoute: AppRoutes.SETTINGS)),
      body: Row(
        children: [
          if (ResponsiveLayout.isDesktop(context)) const AdminSidebar(activeRoute: AppRoutes.SETTINGS),
          Expanded(
            child: Scaffold(
              appBar: AdminTopBar(title: 'Admin Panel Settings', showDrawerButton: !ResponsiveLayout.isDesktop(context)),
              body: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  padding: const EdgeInsets.all(32),
                  child: ListView(
                    children: [
                      const Text('Admin Account Information', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(height: 24),
                      
                      CustomTextField(
                        label: 'Admin Display Name',
                        hint: 'Sarah Connor',
                        controller: settingsController.adminNameController,
                        prefixIcon: Icons.badge_outlined,
                      ),
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        label: 'Secure Notification Email',
                        hint: 'admin@shopelegant.com',
                        controller: settingsController.adminEmailController,
                        prefixIcon: Icons.email_outlined,
                      ),
                      
                      const SizedBox(height: 32),
                      const Text('Security Credentials Change', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(height: 24),
                      
                      CustomTextField(
                        label: 'New Secure Password',
                        hint: '••••••••',
                        controller: settingsController.passwordController,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                      ),
                      const SizedBox(height: 16),
                      
                      CustomTextField(
                        label: 'Confirm New Secure Password',
                        hint: '••••••••',
                        controller: settingsController.confirmPasswordController,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                      ),
                      
                      const SizedBox(height: 40),
                      Align(
                        alignment: Alignment.centerRight,
                        child: CustomButton(
                          text: 'Save Credentials',
                          icon: Icons.save_outlined,
                          onPressed: () => settingsController.saveSettings(),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
