import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ac = Get.find<AuthController>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.shopping_bag_outlined,
                  size: 60, color: Color(0xFF6366F1)),
              const SizedBox(height: 16),
              const Text('Welcome Back!',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text('Login to continue your OA Digital experience',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              CustomTextField(
                label: 'Email Address',
                hint: 'Enter  Email',
                controller: emailController,
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Password',
                hint: 'Enter Password',
                controller: passwordController,
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 40),
              Obx(() => CustomButton(
                    text: 'Login',
                    isLoading: ac.isLoading.value,
                    onPressed: () =>
                        ac.login(emailController.text, passwordController.text),
                  )),
              const SizedBox(height: 16),
              // CustomButton(
              //   text: 'Continue as Guest',
              //   color: Colors.grey[700],
              //   onPressed: () => ac.loginAsGuest(),
              // ),
              // const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? "),
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.REGISTER),
                    child: const Text('Register',
                        style: TextStyle(
                            color: Color(0xFF6366F1),
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
